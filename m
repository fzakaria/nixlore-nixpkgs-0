From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Wed, 29 Apr 2026 15:16:38 +0000
Message-ID: <513610.c4345067762@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4345067762
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From your own example:

> Let me be clearer. The following nix:
> 
> chars = "\\u001BT";

which is a string of 7 characters (backslash, "u", "0", …)

> used to generate TOML
> 
> chars = "\u001BT"

which deserializes to a string of 3 characters (escape, "B", "T"), different than the original nix string

> & it is now generating TOML
> 
> chars = '\u001BT'

which deserializes to a string of 7 characters (backslash, "u", "0", …) – exactly the original nix string that was serialized to TOML.

I'd say that the footgun is when you serialize a string and then it deserializes to a _different_ string and you need to carefully double-escape to get what you want. This particular footgun was around for so long that some users wear a bullet-deflecting shield above their foot and use it to target their shots and now that the gun points forward their setup doesn't work anymore.

The fact that nixlang strings are raw 8-bit strings but you can't write "escape" or "ctrl-b" directly and have to deserialize it from JSON escapes is another story. I'll take JSON deserialization workaround over double-escaping TOML strings workaround.
