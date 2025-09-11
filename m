From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] windmill: 1.474.0 -> 1.542.1
Date: Thu, 11 Sep 2025 16:34:53 +0000
Message-ID: <442084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442084
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be no breaking changes.
**WARN**; Nixos module did not get updated with Postgresql service unit change! Test with the code below added to your config

 NixOS configuration changes required to test with upstream module options
```text
# ERROR; Postgresql initial script procedure has changed
  systemd.services.postgresql.postStart = lib.mkForce "";
  systemd.services.postgresql-setup.postStart = lib.mkAfter ''
          psql -tA <<"EOF"
    DO $$
    BEGIN
        IF NOT EXISTS (
            SELECT FROM pg_catalog.pg_roles
            WHERE rolname = 'windmill_user'
        ) THEN
            CREATE ROLE windmill_user;
            GRANT ALL PRIVILEGES ON DATABASE ${"windmill"} TO windmill_user;
        ELSE
          RAISE NOTICE 'Role "windmill_user" already exists. Skipping.';
        END IF;
        IF NOT EXISTS (
            SELECT FROM pg_catalog.pg_roles
            WHERE rolname = 'windmill_admin'
        ) THEN
          CREATE ROLE windmill_admin WITH BYPASSRLS;
          GRANT windmill_user TO windmill_admin;
        ELSE
          RAISE NOTICE 'Role "windmill_admin" already exists. Skipping.';
        END IF;
        GRANT windmill_admin TO windmill;
    END
    $$;
    EOF
  '';
  # Could also be after "postgresql.target"
  systemd.services.windmill-server.after = ["postgresql-setup.service"];
  systemd.services.windmill-worker.after = ["postgresql-setup.service"];
  systemd.services.windmill-worker-native.after = ["postgresql-setup.service"];
```
- Fix librusty update script
- New upstream post-install step
  - Package the frontend web-app that would be downloaded
  - Skip npm post-install buildstep
  - Add script to automatically fetch newer frontend
- Update to 1.542.1
  - Fix patches to windmill worker backend
  - Mirror upstream features (got reworked)
  - Changed python dependency from python3 to python312 to be future-compatible

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Manual verification of windmill runtimes that are enabled through rust backend features
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442084
base-commit: 312338e664c0390415b49859a26992b9eff44d71
