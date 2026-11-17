From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [26.05] perlPackages: bulk security updates
Date: Tue, 17 Nov 2026 12:01:58 +0000
Message-ID: <589485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589485
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/580162

> This PR updates perlPackages with security fixes.
>   - perlPackages.DBI: 1.653 -> 1.656 (CVE-2026-88815, CVE-2026-88816, CVE-2026-108518, CVE-2026-111879)
>   - perlPackages.Imager: 1.036 -> 1.040 (CVE-2026-102504, CVE-2026-102505)
>   - perlPackages.ExtUtilsTypemapsDefault: 1.05 -> 1.07 (https://github.com/advisories/GHSA-g3mm-4ggm-mrv5, https://github.com/advisories/GHSA-h5wv-6qvp-x98v)
>   - perlPackages.HTTPHeadersActionPack: 0.09 -> 0.10 (https://github.com/advisories/GHSA-q4hv-hfj9-x4r5)
>   - perlPackages.EmailSender: 2.600 -> 2.603 (https://github.com/advisories/GHSA-j6jw-3jf9-6hc7)
>   - perlPackages.podlators: 5.01 -> 6.1.1 (https://github.com/advisories/GHSA-qcgj-vx8w-rqfq)
>   - perlPackages.NetIDNEncode: 2.500 -> 2.590 (https://github.com/advisories/GHSA-xw3q-mp5h-p8jx, https://github.com/advisories/GHSA-qffm-j59f-77qw, https://github.com/advisories/GHSA-xcgq-9mhw-ww57, https://github.com/advisories/GHSA-vx57-287r-4h84, https://github.com/advisories/GHSA-m8c4-89qh-3j3f, https://github.com/advisories/GHSA-653x-rhrr-h9h8, https://github.com/advisories/GHSA-4v8j-337r-265v)
>   - perlPackages.Plack: 1.0053 -> 1.0057 (CVE-2026-110332, CVE-2026-110333, CVE-2026-110334, CVE-2026-110335, https://github.com/advisories/GHSA-jmh5-fmfv-h6f8)
>   - perlPackages.Starman: 0.4018 -> 0.4019 (https://github.com/advisories/GHSA-xcqf-6xfj-3q3x, https://github.com/advisories/GHSA-2826-qw6w-9h42, https://github.com/advisories/GHSA-4q75-5w63-6hx7, https://github.com/advisories/GHSA-frrh-cv34-87px)
>   - perlPackages.PlackMiddlewareReverseProxy: 0.16 -> 0.17 (CVE-2026-110335)
>   - perlPackages.HTTPBody: 1.23 -> 1.24_01 (https://github.com/advisories/GHSA-69q5-rpx8-8vpq, https://github.com/advisories/GHSA-x8v7-c392-2j82, https://github.com/advisories/GHSA-xcwx-vggw-cvw9, https://github.com/advisories/GHSA-hm6g-hrhc-g7hv, https://github.com/advisories/GHSA-xw3w-872r-g8q5, https://github.com/advisories/GHSA-q6fp-395r-83jv, https://github.com/advisories/GHSA-288c-cm7p-6mc5, https://github.com/advisories/GHSA-w2gq-c2cx-w9q6, https://github.com/advisories/GHSA-8xfg-4mgm-gg2r)
>   - perlPackages.MIMETools: 5.509 -> 5.522 (https://github.com/advisories/GHSA-8mr9-wfcj-h3rm, https://github.com/advisories/GHSA-7m3r-rg8x-jrmh, https://github.com/advisories/GHSA-c5m8-q98x-42wx, https://github.com/advisories/GHSA-4hx4-q2mp-7h24, https://github.com/advisories/GHSA-cgxv-575f-wxjm, https://github.com/advisories/GHSA-h2xx-9xmf-ppmv, https://github.com/advisories/GHSA-jq2x-c3x3-gv8c, https://github.com/advisories/GHSA-x3mf-3f47-pgpf, https://github.com/advisories/GHSA-hx8x-4mjr-grc3, https://github.com/advisories/GHSA-xrpv-r4cr-x2x4)
>
> Dependencies:
> - perlPackages.TestTimer: init at 2.12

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
GitHub: https://github.com/NixOS/nixpkgs/pull/589485
base-commit: 23255fd1ec5a4d614744423274a327e2be66e8f7
