From: "yuezk" <yuezk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpclient: 2.6.5 -> 3.0.5
Date: Sun, 01 Nov 2026 15:34:49 +0000
Message-ID: <573002.c6560054380@nixpkgs.nixlore.dev>
In-Reply-To: <573002@nixpkgs.nixlore.dev>
References: <573002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573002#issuecomment-6560054380
X-GitHub-Login: yuezk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@booxter @nappairam Thanks for reporting and testing this. I reproduced the precedence issue and merged an upstream fix: https://github.com/yuezk/GlobalProtect-openconnect/pull/689.

Registration now also updates the callback default in the first active desktop-specific user override that contains it, following XDG_CURRENT_DESKTOP order. This covers niri-mimeapps.list and other desktop overrides while preserving unrelated settings. The final effective-handler check remains in place.

The regression test passes, and I verified the registration path against upstream xdg-mime 1.2.1 with isolated configuration. The fix is on main; it has not yet been tested in a native Niri session.
