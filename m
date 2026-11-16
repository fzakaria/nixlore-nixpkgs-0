From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] perlPackages.cgi: 4.59 -> 5.02
Date: Mon, 16 Nov 2026 10:33:33 +0000
Message-ID: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating and upgrading `perlPackages.cgi` to fix various vulnerabilities.

This is done in two commits to have a note where upstream expects breaking changes might happen and because stable might not want the breaking changes. Please tell me if these commits should be squashed instead.

> Most changes only affect malicious or malformed requests. Review the following before upgrading; full details are in the Changes file.
> - Behind a reverse proxy, generated URLs no longer use X-Forwarded-Host. Configure the proxy to pass the correct Host header (e.g. Apache ProxyPreserveHost On, nginx proxy_set_header Host $host) or SERVER_NAME, or, if every request comes through a proxy that sets the header, set $CGI::TRUST_X_FORWARDED_HOST = 1.
> - Request size limits now apply by default: $CGI::POST_MAX (128MB), $CGI::MAX_PARAMS (10,000) and $CGI::MAX_UPLOADS (1,000). Requests exceeding them get a 413 Request entity too large cgi_error. Set any of them to -1 to remove the limit.
> - Upload filenames no longer include any client side path. The raw value is still in uploadInfo($fh)->{'Content-Disposition'}, or set $CGI::SANITIZE_UPLOAD_FILENAMES = 0. redirect() no longer HTML decodes its URL: pass /x?a=1&b=2, not /x?a=1&amp;b=2.
> - Taint mode users must untaint the additional values listed in issue 13.
> - CGI::Cookie dies if path, domain or expires contain ; or control characters.
> - The minimum perl version is now 5.10.

See this upstream PR for more info https://github.com/leejo/CGI.pm/pull/279

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588958
base-commit: 3a5a68e076a3c7630c3bddb90ffac2f837d2a3b2
