From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sun, 12 Oct 2025 11:52:32 +0000
Message-ID: <448921.c3394245702@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3394245702
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you saying that if you now manually trigger a renewal it will fail again? If so, then my theory doesn't really stand.

Yes, (manually) restarting the renewal service fails every time if there is a 404 cert in `/var/lib/acme/.lego/<domain>`.
I just noticed it after:
1. switching back from Buypass to Let's Encrypt, rebuilding, and the renewal unit being restarted (for domain `ymstnt.com`)
2. after updating nixpkgs, rebuilding, and the renewal unit being restarted (for domain `ntfy.ymstnt.com`)

> If be curious if the serial of the expired cert matches the serial returned in that ARI error.

Yes, they match:
```console
❯ journalctl -xeu acme-order-renew-ntfy.ymstnt.com.service | grep serial | tail -n1
Oct 12 12:17:40 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1984146]: 2025/10/12 12:17:40 acme: error: 404 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: Could not validate ARI 'replaces' field :: request included `replaces` field, but no current certificate with serial "032d26e1bc77697ff930a1dbc2ae2b463d1a" exists

❯ , openssl x509 -in acme.bak-2025-10-12-ymstnt.com-renewal-broke-again/.lego/ntfy.ymstnt.com/748661661a99cbbf91d5/ntfy.ymstnt.com.crt -noout -serial 
serial=032D26E1BC77697FF930A1DBC2AE2B463D1A
```
This is unrelated, but I think after many cert renewals today I have hit some rate limit, but there's no error message about it, the lego process has been hanging for 1.5 hours now, I restarted it a few times since and it keeps hanging:
```console
Oct 12 12:20:15 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1985493]: Waiting to acquire lock in /run/acme/
Oct 12 12:20:15 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1985493]: + set -euo pipefail
Oct 12 12:20:15 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1985493]: + echo c13d2c8597781d2f7f1f
Oct 12 12:20:15 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1985493]: + cmp -s domainhash.txt certificates/domainhash.txt
Oct 12 12:20:15 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1985493]: + lego --accept-tos --path . --email <redacted> --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --key-type ec256 -d ntfy.ymstnt.com run
Oct 12 12:20:16 raspi-doboz acme-order-renew-ntfy.ymstnt.com-start[1985501]: 2025/10/12 12:20:16 [INFO] [ntfy.ymstnt.com] acme: Obtaining bundled SAN certificate
```
