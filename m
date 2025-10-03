From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal: Python-related failure when starting calibration.
Date: Fri, 03 Oct 2025 03:29:51 +0000
Message-ID: <448007.c3364100787@nixpkgs.nixlore.dev>
In-Reply-To: <448007@nixpkgs.nixlore.dev>
References: <448007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448007#issuecomment-3364100787
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so it’s trying to create stuff in the store at runtime (which is readonly). I suppose I got lucky by not needing special drivers. It *should* be running/building/saving stuff in a place like `/var/lib/DisplayCAL` to be more in line with how other Nix pkgs work. I wonder if there’s an environment variable to for its runtime directory the bin can be wrapped… 🤔 If it’s not simple, it might be work opening an upstream issue to make it configurable for cases like this.
