From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Mon, 01 Jun 2026 17:40:55 +0000
Message-ID: <526068.c4595037287@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4595037287
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah yeah I forgot the filter for lists... wouldn't something like this suffice?

```diff
else if isList v then
       if all isString v then
         toOption indent n (concatStringsSep " " v)
       else
-        map (formatKeyValue indent n) v
+        (map (formatKeyValue indent n) (filter isPrimitive v))
+        ++ (map (formatKeyValue indent n) (filter (e: !isPrimitive e) v))
```

separate primitive & non-primitive values, then call `formatKeyValue` with them in that order

so this

```nix
mixed_list_setting = [
  "first_item"
  { two = 2; }
  3
  {
    _section.name = "something";
    foo = "bar";
  }
  "last_item"
];
```

gets parsed into

```doveconf
mixed_list_setting = first_item
mixed_list_setting = 3
mixed_list_setting = last_item
mixed_list_setting {
  two = 2
}
mixed_list_setting something {
  foo = bar
}
```
