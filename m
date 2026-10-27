From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Tue, 27 Oct 2026 18:55:09 +0000
Message-ID: <578400.c6450874680@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-6450874680
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly idea, but if the openssl route is not pursued, maybe could have a wrapper around curl like:
```sh
#!/usr/bin/env -S bash -Eeuo pipefail
out="$(curl -sw '%{certs}' "${@: -1}" | upki revocation check )"
if [[ "$out" != "NotRevoked" ]]; then
  echo "Certificate possible revoked or something" >&2
  exit 1
fi
curl "$@"
```
if patching curl is also not recommended
