From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/sources: remove absolute path literals
Date: Wed, 06 May 2026 22:38:12 +0000
Message-ID: <514226.c4392705181@nixpkgs.nixlore.dev>
In-Reply-To: <514226@nixpkgs.nixlore.dev>
References: <514226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514226#issuecomment-4392705181
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rebmit 

I'm not sure I understand the issue. Can you provide a minimal example where the old `absolutePath` and new `absolutePath` produce different results?

Old:

```nix
absolutePath =
  base: path: if lib.hasPrefix "/" path then path else toString (/. + "${base}/${path}");
```

New:

```nix
absolutePath =
  base: path:
  if lib.hasPrefix "/" path then
    path
  else if lib.hasPrefix "/" base then
    "${base}/${path}"
  else
    "/${base}/${path}";
```
