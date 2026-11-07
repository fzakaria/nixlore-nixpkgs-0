From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hentai-at-home: 1.6.5 -> 1.6.6
Date: Sat, 07 Nov 2026 08:58:58 +0000
Message-ID: <584339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584339
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forums.e-hentai.org/index.php?showtopic=234458

> 1.6.6 [SECURITY, IMPORTANT] - 2026-11-05
>
> - Corrected a missing directory-traversal check in the H@H Gallery Downloader code that could potentially have allowed the server to tell the client to overwrite any file that was write-accessible for the user H@H was running as with an arbitrary file, by injecting a file path as a filename in the gallery meta file. This breaks the fundamental H@H security principle where the server is never supposed to be able to tell the client to do anything dangerous.
>
> Under some hypothetical and unlikely circumstances, this could have been leveraged by a MitM to do the same thing. Specifically, a malicious party would have had to be in a position to intercept and alter data received from the server, and the client's owner must have actively requested a gallery download via the site at the same time.
>
> There was no way for a MitM to activate the download mechanism independently, as there is no way to start the downloader unless the server explicitly sends a "start the downloader" command to the client - this command cannot be forged unless the client's secret key has been leaked. There are no indicators that this has ever been exploited.
>
> While the activation of the H@H Downloader mechanism has been disabled server-side for any client running versions prior to this update, the potential for the server to activate and exploit this mechanism remains until the client is updated. As such, we recommend updating as soon as possible, even if you do not use the H@H Downloader.
>
> Due to the security implications, this update will be made mandatory unless any issues are discovered shortly after release.
>
> Thanks to oOoEstheiM for privately reporting this issue.
>
>
> - Added a signature to RPC responses to detect and reject alterations in general. (This prevents a MitM from interfering with other client operations, but is considered hardening, as it was found to have no significant security impact since H@H was designed not to trust the server in the first place.)
>
> - Added a signature to the gallery downloader meta files to detect and reject altered file lists.
>
> - Added additional hardening to ensure that filenames and filetypes provided to the downloader can only correspond to those that are allowed in the gallery system.
>
> - Since the file hash is not always known when requesting resampled images via the H@H Downloader, and these requests are not latency-sensitive, these file downloads now always use HTTPS. Note that this is not necessary elsewhere, since the hash is otherwise always known, and the file can therefore be verified regardless of transport.
>
> - If we bail out on startup because the available disk space is less than the assigned cache size, we now explicitly print both the required and actual available space.
>
> - The client will now properly handle the FAIL_STARTUP_LOOP and FAIL_UNSUPPORTED_LOCATION startup codes, instead of failing back to re-request the ID and key.
>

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584339
base-commit: 432465c1ea13c62ad2fa3fe522af6f7b2d33bd87
