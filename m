From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.literalExpression: tag generated code blocks with `nix`, add usage example and describe function arg; lib.literalCode: init
Date: Thu, 04 Dec 2025 23:03:40 +0000
Message-ID: <467878.c3614673133@nixpkgs.nixlore.dev>
In-Reply-To: <467878@nixpkgs.nixlore.dev>
References: <467878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467878#issuecomment-3614673133
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> properly include the `nix` tag when generating code blocks created by `lib.literalExpression`

Awesome. :+1: 



> `lib.literalCode`, closing #319796 (name probably not final), for generating arbitrarily tagged code blocks.

Not sure. Examples and defaults are always Nix expressions. We do have code in other languages occasionally, but that's always quoted, so that they are still in the Nix language.

So the correct way to render this is to make use of annotated string highlighting, and then `literalCode` is as simple this:

```nix
let
  literalCode = languageTag: code: lib.literalMD ''/* ${languageTag} */ '''${code}''''';
in
literalCode "bash" ''
  echo Hello world
''
```

which is:

```nix
{
  _type = "literalMD";
  text = "/* bash */ ''echo Hello world\n''";
}
```

I don't know if our renderer supports that feature. Otherwise we could approximate it with markdown like

````md
```
''
```
```bash
echo Hello world
```
```
''
```
````

That's not quite as pretty, but correct, and pretty close to what you were outputting.

I think I also like doing more of this on the Nix side. It keeps the interface between the Nix code and Python code a bit simpler. I don't feel strongly about this aspect though.

Also usage example in the documentation would be very helpful.
