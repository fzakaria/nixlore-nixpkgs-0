From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Thu, 14 Aug 2025 13:50:35 +0000
Message-ID: <433676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blog.nginx.org/blog/native-support-for-acme-protocol

I tried to build and test the new acme module (ngx_http_acme_module) for nginx.

This is a working proof of concept, many things can still be improved.

Maybe integrate this acme module directly in NixOS nginx module so it can be enabled with a simple flag.

I asked the @NixOS/acme team for a first review.

Someone from the @Nixos/rust team could also tell me if my way of packaging a Rust module is wrong and how it could be improved ?

The test is set up for http and tls challenges.

http challenge:
```
acme # [   43.269979] pebble[596]: Pebble 2025/10/09 09:53:11 Pulled a task from the Tasks queue: &va.vaTask{Identifier:acme.Identifier{Type:"dns", Value:"webserverhttpchallenge.example.test"}, Challenge:(*core.Challenge)(0xc000282500), Account:(*core.Account)(0xc0002f7c20), AccountURL:"https://acme.test/my-account/3d59df62ca11b768", Wildcard:false}
acme # [   43.297767] pebble[596]: Pebble 2025/10/09 09:53:11 Starting 3 validations.
acme # [   43.306745] pebble[596]: Pebble 2025/10/09 09:53:11 Attempting to validate w/ HTTP: http://webserverhttpchallenge.example.test:80/.well-known/acme-challenge/11GjOFtYwRyHx6JfT6cRDMMVINZtTweEXq2J7SynNcE
acme # [   43.322176] pebble[596]: Pebble 2025/10/09 09:53:11 Attempting to validate w/ HTTP: http://webserverhttpchallenge.example.test:80/.well-known/acme-challenge/11GjOFtYwRyHx6JfT6cRDMMVINZtTweEXq2J7SynNcE
acme # [   43.344918] pebble[596]: Pebble 2025/10/09 09:53:11 Attempting to validate w/ HTTP: http://webserverhttpchallenge.example.test:80/.well-known/acme-challenge/11GjOFtYwRyHx6JfT6cRDMMVINZtTweEXq2J7SynNcE
acme # [   43.436847] pebble[596]: Pebble 2025/10/09 09:53:11 authz -DklWr01K2IqZ5CkCtNQI8mTsOyn85FwgPbHeULGDwk set VALID by completed challenge dpfAL_MaophMObc8uLQ1zhu9lgznJ1BRNnKR7hAmvk0
webserverhttpchallenge: must succeed: openssl s_client -brief -CAfile /tmp/ca.crt -verify 2 -verify_return_error -verify_hostname webserverhttpchallenge.example.test -servername webserverhttpchallenge.example.test -connect webserverhttpchallenge.example.test:443 < /dev/null
webserverhttpchallenge # Connecting to 2001:db8:1::2
webserverhttpchallenge # CONNECTION ESTABLISHED
webserverhttpchallenge # Protocol version: TLSv1.3
webserverhttpchallenge # Ciphersuite: TLS_AES_256_GCM_SHA384
webserverhttpchallenge # Peer certificate:
webserverhttpchallenge # Hash used: SHA256
webserverhttpchallenge # Signature type: ecdsa_secp256r1_sha256
webserverhttpchallenge # Verification: OK
webserverhttpchallenge # Verified peername: webserverhttpchallenge.example.test
webserverhttpchallenge # Negotiated TLS1.3 group: X25519MLKEM768
webserverhttpchallenge # DONE
webserverhttpchallenge: (finished: must succeed: openssl s_client -brief -CAfile /tmp/ca.crt -verify 2 -verify_return_error -verify_hostname webserverhttpchallenge.example.test -servername webserverhttpchallenge.example.test -connect webserverhttpchallenge.example.test:443 < /dev/null, in 0.13 seconds)
```
tls challenge:
```
acme # [   42.177498] pebble[596]: Pebble 2025/10/09 09:53:10 Pulled a task from the Tasks queue: &va.vaTask{Identifier:acme.Identifier{Type:"dns", Value:"webservertlschallenge.example.test"}, Challenge:(*core.Challenge)(0xc000095ae0), Account:(*core.Account)(0xc0002464e0), AccountURL:"https://acme.test/my-account/5d69c863072762df", Wildcard:false}
acme # [   42.197322] pebble[596]: Pebble 2025/10/09 09:53:10 Starting 3 validations.
acme # [   42.269646] pebble[596]: Pebble 2025/10/09 09:53:10 authz Rg0gFMztw5ozJjVKq5Whmr5SuG7aehfyVSv4GeA0eXQ set VALID by completed challenge JXhKYxrFanv83taBrX_mUqJ5wKhvhd_EgHl3O-GZrz4
webservertlschallenge: must succeed: openssl s_client -brief -CAfile /tmp/ca.crt -verify 2 -verify_return_error -verify_hostname webservertlschallenge.example.test -servername webservertlschallenge.example.test -connect webservertlschallenge.example.test:443 < /dev/null
webservertlschallenge # Connecting to 2001:db8:1::3
webservertlschallenge # CONNECTION ESTABLISHED
webservertlschallenge # Protocol version: TLSv1.3
webservertlschallenge # Ciphersuite: TLS_AES_256_GCM_SHA384
webservertlschallenge # Peer certificate:
webservertlschallenge # Hash used: SHA256
webservertlschallenge # Signature type: ecdsa_secp256r1_sha256
webservertlschallenge # Verification: OK
webservertlschallenge # Verified peername: webservertlschallenge.example.test
webservertlschallenge # Negotiated TLS1.3 group: X25519MLKEM768
webservertlschallenge # DONE
webservertlschallenge: (finished: must succeed: openssl s_client -brief -CAfile /tmp/ca.crt -verify 2 -verify_return_error -verify_hostname webservertlschallenge.example.test -servername webservertlschallenge.example.test -connect webservertlschallenge.example.test:443 < /dev/null, in 0.17 seconds)
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/433676
base-commit: dfce2e038fa6fdbdfe2b9797b4738f6d694a8774
