From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: customize update commit body
Date: Fri, 19 Sep 2025 14:48:10 +0000
Message-ID: <442579.rc2363161934@nixpkgs.nixlore.dev>
In-Reply-To: <442579.rc2362804603@nixpkgs.nixlore.dev>
References: <442579@nixpkgs.nixlore.dev> <442579.rc2362804603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442579#discussion_r2363161934
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-xanmod.sh b/pkgs/os-specific/linux/kernel/update-xanmod.sh
> @@ -87,3 +87,18 @@ update_variant() {
> [...]
> +"
> +
> +COMMIT_BODY_JSON=$(echo "$COMMIT_BODY" | jq -R -s -c)
> +
> +cat <<EOF
> +[{
> +    "commitBody": $COMMIT_BODY_JSON
> +}]

Well, I haven't though about that, so thanks for the suggestion.

I just want to note that I was specifying all the attributes that [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#supported-features) mention, before:
```bash
cat <<EOF
[{
    "attrPath": $ATTR_PATH,
    "oldVersion": $OLD_VERSION,
    "newVersion": $NEW_VERSION,
    "files": [ "$FILE_PATH" ],
    "commitBody": $COMMIT_BODY_JSON
}]
EOF
```
Which is what other scripts were doing, but from my tests I found that only `commitBody` is necessary, here. I haven't dived deep in the update script code, but it appears to me that it [fills in those missing attributes](https://github.com/NixOS/nixpkgs/blob/6333212a7354373a9643aa1f6066e72d8643248b/maintainers/scripts/update.py#L325-L366).

If we had to specify all of them, I think I'd preferred the heredoc since it's a bit cleaner than having to pass a bunch of args to jq, but the result turned out to be quite nice:
```bash
jq -n --arg commitBody "$COMMIT_BODY" '[{
  commitBody: $commitBody
}]'
```
