From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Sat, 11 Apr 2026 01:23:51 +0000
Message-ID: <505159.c4227596769@nixpkgs.nixlore.dev>
In-Reply-To: <505159@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#issuecomment-4227596769
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I don't think it requires a particular icon theme? It looks like it pulls from whichever icon set you have:
```css
#sysboard .key-Shift label {
	background-image: -gtk-icontheme("keyboard-shift-symbolic");
}

#sysboard .key-Backspace label {
	background-image: -gtk-icontheme("edit-clear-symbolic");
}

#sysboard .key-Space label {
	background-image: -gtk-icontheme("keyboard-spacebar");
}

#sysboard .key-Enter label {
	background-image: -gtk-icontheme("keyboard-enter");
}
```

It looks like you can change the `style.css` file (which should be in .config for this derivation) to just use a text label, though I can't verify this as I'm not at my computer right now. I will look into it later.

```css
#sysboard .key-Shift label,
#sysboard .key-Backspace label,
#sysboard .key-Space label,
#sysboard .key-Enter label {
	font-size: 0px; /* Change this to eg 18px */
	background-position: center;
	background-size: 32px;
	background-repeat: no-repeat;
}
```
