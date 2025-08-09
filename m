From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] calamares: 3.3.13 -> 3.4.0, qt6-ize, clean up
Date: Sat, 09 Aug 2025 19:15:20 +0000
Message-ID: <430636.r3103217027@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636#pullrequestreview-3103217027
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Testing this out noticed a couple of regressions
- Removing 0007 breaks setting user keyboard on GNOME, but this should be fixed upstream by GNOME so we can just wait instead of patching https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/7761
- Removing 0003 and using pkexec directly breaks opening links in Firefox, as it tries to open them as root: `Running Firefox as root in a regular user's session is not supported.  ($XAUTHORITY is /run/user/1000/.mutter-Xwaylandauth.30BWA3 which is owned by nixos.)`. We could wrap xdg-open for calamares to open as user instead.
