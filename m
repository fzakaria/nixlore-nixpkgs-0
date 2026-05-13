From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm should use systemd-userdbd
Date: Wed, 13 May 2026 14:15:06 +0000
Message-ID: <458058.c4441905648@nixpkgs.nixlore.dev>
In-Reply-To: <458058@nixpkgs.nixlore.dev>
References: <458058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458058#issuecomment-4441905648
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick update for 26.05, summarizing a chat I had with @emilazy and @ElvishJerricco on Matrix:
I think we figured out a path forward to enable systemd-userdbd by default _after_ 26.05. We'd have to address a couple of issues (e.g. nixbld users being classified as regular users rather than system users), and doing that in a rush could cause more problems (how would those changes interact with userborn/systemd-homed/etc); so we'll go ahead with the workaround in #517777 for 26.05.

I'm currently running `staging-next`+#517777 on my system and haven't encountered any issues from that, but I honestly also don't quite understand why it's needed. 🤔 Strange, but if it helps us ship gnome 50 in time, I guess it'll work.

---

Also thanks again to @nikamarisa for the super helpful comment above. For a bit of context of why I went with the PAM security wrapper in my PR: https://github.com/NixOS/nixpkgs/blob/8eff708f201cd8129db62fd66a729654c08c1926/pkgs/README.md?plain=1#L65

I'm sure `pam_sduserdb` is fine, but the more conservative solution to me seemed to be to make `unix_chkpwd` work like it does on other distributions.
