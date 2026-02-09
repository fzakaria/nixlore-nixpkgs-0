From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent hardening changes to `wpa_supplicant` affecting private wifi connections
Date: Mon, 09 Feb 2026 15:45:45 +0000
Message-ID: <488770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488770
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @rnhmjoj to bring you into the loop.

My school wifi has a ca-bundle.crt file that's used to authenticate to their private wifi network. The recent hardening changes to wpa_supplicant prevented it from being able to read the certificate file in my user home folder. I never added this certificate to my dotfiles since I keep those public, so I can't just link the certificate to /etc/wpa_supplicant/ with the correct permissions, which is now needed due to the hardening efforts.

I was thinking that maybe I modify the systemd service hardening to allow access to another path on my system, which would contain the certificate file, but I wanted to know if there were maybe other, better ways that I should've been handling this certificate from the beginning.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488770
