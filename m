From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Fri, 21 Nov 2025 15:44:36 +0000
Message-ID: <462935.c3563579418@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3563579418
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this! I would also want to mention (for posterity etc.) that Orca (when accidentally enabled) seems to be responsible for some of the most incomprehensible behavior I have ever experienced a computer exhibit.

Orca defaults to `Insert` as a modifier key (and I can't see a way to disable this feature entirely):

https://github.com/user-attachments/assets/ac027252-acb4-4766-8374-d1d020196c47

Accidentally hitting the `Insert` key (or some other combination of keys, often just Alt+Tab or Ctrl+Tab was enough?) would result in behavior somewhat similar to a stuck Alt/Ctrl key, except being able to cause effects that I am not aware of any key bindings for (in fact, the `D` key suddenly being stuck cycling between items in VSCode's status bar, is what really made me suspect Orca, on top having had to disable its TTS, after updating the other day).

Nothing I could think of searching anywhere, resulted in *any* indication of what could possibly cause such behavior.
(I suppose that's somewhat expected as unwanted Orca was a NixOS-specific bug, and anyone intentionally enabling Orca actually means to use the modifier key for its intended purposes, so there was no real reason for anyone to complain)

What I *should've* done from the start is `systemctl --user stop orca`, after which the haunting appears to be gone.
