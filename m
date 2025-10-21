From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: opensshTest
Date: Tue, 21 Oct 2025 05:03:38 +0000
Message-ID: <453782.c3424681139@nixpkgs.nixlore.dev>
In-Reply-To: <453782@nixpkgs.nixlore.dev>
References: <453782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453782#issuecomment-3424681139
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native build input issue is softhsm: I removed softhsm for pkcs11-provider because of [issues I ran into](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pk/pkcs11-provider/package.nix#L47) (note the comment, it was causing openssl to fail to quit properly). I did it here too, and got a passing suite at the expense of a couple skipped tests:

```
openssh-test> run test agent-pkcs11-restrict.sh ...
openssh-test> SKIPPED: No PKCS#11 library found
openssh-test> run test agent-pkcs11-cert.sh ...
openssh-test> SKIPPED: No PKCS#11 library found
```

Currently trying to see if reverting https://github.com/openssh/openssh-portable/commit/ac4457787900c99ada9cc3768249291b002fa16e makes the failure go away, it would be a better solution than just not checking SSH PKCS#11 support... (edit: it does not).
