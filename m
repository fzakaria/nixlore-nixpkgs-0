From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Thu, 05 Mar 2026 19:25:09 +0000
Message-ID: <495303.c4007199401@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4007199401
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @TLATER this is exactly the kind of feedback I wanted.

I want to recognize that I know there is a lot of baggage surrounding secrets. But I think it is unfair to block any work on secrets by requiring them to solve every problems.

Contracts originated from a few considerations:

- **Code reuse**. Setting up a database, reverse proxy, SSO auth and others should not live inside modules. There should be some common reusable code for these concerns. This avoids everyone wasting their time making their own implementation and will increase code quality.
- **Loose coupling**. Modules that use a contract do not care how they are implemented as long as the implementation follows the behavior outlined by the contract.
- **Separation of concerns**. The consumer and provider are separated with a clear boundary. The maintainer of a module using a contract can be different from the maintainers of the implementation, allowing them to be experts in their own respective fields.
- **Extensibility**. The final user themselves can choose an implementation, even new custom implementations not available in nixpkgs, without changing existing code.
- **Testability**. Thanks to NixOS VM test, we can ensure each implementation of a contract, even custom ones, provides required options and behaves as the contract requires thanks to generic NixOS tests.

All that to say I don't think it should be contracts' role to impose one way of working. Actually quite the opposite, I see contracts as a way to decouple parts of the whole NixOS system and allow for experimentation. Similarly, I wouldn't see it as necessarily an issue to have multiple contracts with different options for a common concept. For example for backups, backing up files and databases are using totally different and incompatible mechanisms.

In that light, I see the effort of correctly using `LoadCredential` as an effort totally worth undertaking but it should be kept orthogonal. Separating the two is IMO a survival necessity otherwise we'll never get there. Of course, one shouldn't hinder the other and it is fair to ask for that.

> you have to explicitly do indirection by manually setting serviceConfig.LoadCredential and then hard-coding a path to /run/credentials

I don't see how this is bad because it's not leaking secrets. It could be argued that it's a clumsy API that could be hidden by a NixOS systemd specific option (which I did undertake in a previous PR but that's another story).

> neuter the usefulness of DynamicUser by making a static user/group after all (as many services do, presumably because people don't know about LoadCredential).

That is completely fair and a misuse of systemd configuration. I'd argue this should be solved by at least better documentation which is completely lacking in the NixOS manual, nixpkgs manual or NixOS wiki (in order of preference for this to exist in). We should be able to review PRs that handle secrets with systemd and redirect to a page explaining the established best practices with motivation. But again, this should be an orthogonal effort.

> Any sane implementation using LoadCredential on the other hand would also inherently break the contract as written, because the secrets will only exist at service runtime, not immediately after deployment.

I don't see how. I envisioned the contract to work this way with `DynamicUser` and `LoadCredential`:

```nix
# Consumer
{ config, ... }:
let
  cfg = config.myservice;
in
{
  options = {
    myservice.mysecret.input = {
      # Pseudo code here, think of these surrounded by mkOption and setting the default.
      owner = "root";
      group = "root";
      mode = "0440";
    };
  };

  config = {
    systemd.services.myservice = {
      serviceConfig = {
        DynamicUser = true;
        LoadCredential = [ "MYSECRET:${cfg.mysecret.output.path}" ];
      };
      environment.MYSECRET = "%d/MYSECRET";

      # Maybe a new option could be introduced which sets both environment and LoadCredntial
      # secrets.MYSECRET = cfg.mysecret.output.path
    };
  };
}
```

So having the contract doesn't hinder using `LoadCredential` although it doesn't force one to use it correctly either.

> I also don't see too clearly how this would integrate with services like e.g. vault, or more complex things like secrets that are encrypted-at-rest, while integrating cleanly with more granular service management than the activation script.
> It'd be nice to see at least a sketch of how more sophisticated secrets management than shoving around files would be implemented. It's probably possible to adhere to this contract, but I think it would be limiting and encourage bad practices (like what we do today with creating secrets in multiple locations just so that systemd-creds can read them from somewhere).

AFAIK services consume secrets in 3 fashion:

- Reading environment variables.
- Reading a file.
- Embedded in the their configuration file. (Good services allow to specify a file in that configuration so we're back to reading a file, bad ones require us to generate this config at runtime but this is a separate issue).

If any, the quantity of services that handle getting secrets from vault is very small in NixOS. So if one uses Vault, they will anyway need to create some adapter to fit how upstream services handle secrets. I don't see how to get away without this. I think it will be the same for other such more complex secrets providers.

For encrypted-at-rest, do you mean secrets that would be decrypted as the systemd service starts? The only module using `LoadCredentialEncrypted` is radicle and it's super cool but imposing that to others should be done in a separate effort.

For better or worse, the current state in NixOS is using a file for the common denominator to share secrets. That's where the contract meets users by making the situation a bit better still by removing this possible permission mismatch and runtime error.

> In my eyes, ideally a secrets management contract for NixOS wouldn't worry about file ownership as a first-class citizen. That seems like a detail of methods of storing secrets, rather than communicating how secrets should be found and accessed in general.

About finding secrets, you can't get around the fact that you need to distinguish secrets. We need to name them and have a mapping between the filesystem where files are stored encrypted and that name.

Currently this mapping is manual and sometimes tedious. I assume you're saying it would be great if this mapping was done automatically? Like the Vars initiative? A service could then request for a secret and it is automatically created at deploy time for example.

In any case, I still think this contract has value. Because at some point that automated system will need to make this secret available to the service in the way the service expects it. And this is what the contract encodes. We can always create a second more overarching contract which handles nicely such automated systems when we get there.

> I don't mean to make the perfect the enemy of the good, but I feel like this is the type of thing that will be hard to change, and I already see issues. We'd probably do better by looking at the schemas for things like systemd-creds or vault and coming up with a way to implement local-file based secrets using those schemas, rather than the other way around. That'd likely also result in a nicer interface for secrets generation.
> I think it'd be very nice if contracts could help finally get secrets management to be a first-class concept in the NixOS world, but that probably takes a bit more design work. So I agree with @KiaraGrouwstra that this might not be the best use case to choose for a first attempt.

I see what you mean by hard to change but I see this instead as a nice stepping stone to build these automated systems with. Thanks to this contract you get a clean separation between the consumers and the providers. This lets one experiment however they like on the provider side. Now, with the current state of NixOS and its ubiquitous reliance on systemd, the only common denominator for sharing secrets I see in the short and medium term is through files.

Btw that system that translates vault secrets to files for systemd seem to exist: https://github.com/numtide/systemd-vaultd
We could make this system a provider for this contract quite trivially.
