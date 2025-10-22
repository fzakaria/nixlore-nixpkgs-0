From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Wed, 22 Oct 2025 05:38:35 +0000
Message-ID: <437073.c3430577217@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#issuecomment-3430577217
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheRealGramdalf  @jackrosenberg:

I have an idea below for a redesign of the dynamic configuration loader. If we can define multiple files, then it'd be a good idea to *just* have `extraFiles` and nothing else.

# TODO

- [ ] Example for in-line plugin in the option's `example` attr.
- [ ] Reference the docs in the plugin option's description.
- [ ] Change IP address in example.
- [ ] Expose the `finalStaticFile` builder in an internal option.
- [ ] Ensure that only one of `static.file` or `static.settings` is set.
- [ ] Verify the Traefik schema like what the `udev` module does.
- [ ] Re-think the stateful data directory and how it interacts with the `traefik` user.
    - Maybe we can use `ReadWritePaths` or something to ensure `traefik.service` always has access to it, even if the user is different.

### Dynamic config refactor
- [ ] Make `extraFiles` be the only way to influence Traefik's dynamic config.
- [ ] Turn `extraFiles` into the `dynamic.files.<filename>.{file,settings}` interface and always have the dynamic config folder. This will look something like this:
    ```nix
    {
      services.traefik.dynamic = {
        watch = false; # This would be true by default, since we're specifying a real directory.
        directory = "/var/lib/traefik/dynamic";
        files = {
          "10-pangolin-routes".settings = { ... };
          "11-my-custom-routes".file = "/run/user/1000/traefik-routes";
        };
      };
    }
    ```
- Only one of `dynamic.files.<filename>.settings` or `dynamic.files.<filename>.file` must be set per `filename`.
    - Question: would it be better to have an assertion or a simple `either` option type?
- `dynamic.watch` is false if the folder is in the Nix store.
- `dynamic.directory` is `null` by default, signalling that it's a store path, but if set by the user, then:
    - [ ] Copy files to the user-specified mutable folder, otherwise `symlinkJoin`.
        - How do we copy/link files? Should we use a separate service? Tmpfiles?
- [ ] Import deprecated options.
