From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 22 Oct 2026 15:41:05 +0000
Message-ID: <547171.c6344822185@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-6344822185
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @DavHau, thank you for the review!

Some unordered notes (not covering every point):
- `--set` is meant to be file based. The plan was to also add an `--edit` flag which works the way you described it (by using `$EDITOR`), but I haven't gotten to it yet.
- Re: nobody using this in practice. Yeah, the plan is for me and lassulus to switch our machines to it before merging. Even when merged, the module and whatnot wouldn't be enabled by default, so it would be an opt-in thingy for people who want to try it out. I don't have very strong thoughts in any direction here, as this has mostly been lassulus' plan.
- I will try to take care of the typechecking issues.
- The example code used to not live in `modulePath`, but it ended up being put there as a hack in order to allow the nixos tests to also access the files. I don't really remember the details to be honest, but I'll see whether they can be moved into the testing directory.
- "secret sharing" is meant to be handled by the backend, I think? Let's take the VPN example. One would write a configuration file containing the secret logic, which would then get imported by all the machines. The first time the CLI is run for one of the machines, the network ID will get generated. After that, the backend will return the existing ID when other machines use the CLI. at I mean by "multi machine aware" is the fact the backend would need to do some sort of reference counting as to not delete files when one of the machines no longer needs them.
- The feedback cycle issue is one we have discussed many, many (perhaps too many) times in the meetings, funnily enough :) The conclusion we have reached is indeed that backends should preferably just not allow the configuration to read the public files. I don't think it should be our job to handle what happens if a user decides to do so though. This is not a vars specific issue, after all! Indeed, one can write a NixOS configuration that contains a systemd oneshot service that edits the contents of `/etc/nixos/configuration.nix`, thus leading to similar cycles. Still, I will try to mention this explicitly in the documentation.
- I'm not sure what `store` is either :p I think someone suggested this naming in one of the meetings, and it ended up sticking.
