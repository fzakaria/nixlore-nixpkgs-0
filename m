From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: change default keyType to ec384 (P-384)
Date: Fri, 04 Dec 2026 08:20:58 +0000
Message-ID: <597121.c7405818837@nixpkgs.nixlore.dev>
In-Reply-To: <597121@nixpkgs.nixlore.dev>
References: <597121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597121#issuecomment-7405818837
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd I just tested and it regenerated everything. (I assume the old keys were kept and served in the interim like with normal key rotation, but I didn't think to check since it was so quick)
- I activated the new system
- I ran `systemctl status acme-order-renew-${YOUR_DOMAIN_HERE}.service --lines 1000`
- It printed `Registering the account.`, and then got stuck on `dns01: waiting for record propagation.`
- I ran `sudo sh -c "cat /var/lib/acme/.lego/accounts/*/acme-v02.api.letsencrypt.org/*/account.json"` which printed out the old and new accounts
- I updated the `CAA` record's `accounturi` parameter with the `accountURL` of the new EC384 account
- After a few minutes of "propagation"/expiry, it was issued new EC384 certificates
