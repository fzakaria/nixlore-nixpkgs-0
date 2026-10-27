From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add withUpki option
Date: Tue, 27 Oct 2026 18:59:14 +0000
Message-ID: <578400.c6450954839@nixpkgs.nixlore.dev>
In-Reply-To: <578400@nixpkgs.nixlore.dev>
References: <578400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578400#issuecomment-6450954839
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> #!/usr/bin/env -S bash -Eeuo pipefail
> out="$(curl -sw '%{certs}' "${@: -1}" | upki revocation check )"
> if [[ "$out" != "NotRevoked" ]]; then
>   echo "Certificate possible revoked or something" >&2
>   exit 1
> fi
> curl "$@"
> ```

This actually doesn't protect you -- an on-route attacker could proxy your first request to the actual site and your second request to the attacker-controlled domain :)
