From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: better test and tmpdir resolution
Date: Sun, 18 Jan 2026 14:33:39 +0000
Message-ID: <481321.rc2702466762@nixpkgs.nixlore.dev>
In-Reply-To: <481321.rc2702461223@nixpkgs.nixlore.dev>
References: <481321@nixpkgs.nixlore.dev> <481321.rc2702461223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481321#discussion_r2702466762
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/homebox.nix b/nixos/tests/homebox.nix
> @@ -25,13 +27,37 @@ in
> [...]
> +        --header 'Authorization: {token}' \
> +        --data '{{\"name\":\"testitem\",\"locationID\":\"{location_id}\"}}' \
> +      ")
> +      item_id = json.loads(item)["id"]
> +      node.succeed(f"curl --request POST --fail 'http://localhost:${port}/api/v1/items/{item_id}/attachments' \
> +        --header 'Authorization: {token}' \
> +        --form 'file=test;type=text/plain;filename=test.txt' \
> +        --form name=test.txt \

I checked out the git commit with the test (before HBOX_STORAGE_CONN_STRING gets changed), and ran the test. It succeeds. Then I removed TMPDIR, and watched the test fail. Good. But I don't understand what it uploads as an attachment, as I don't see "test" or "test.txt" anywhere except for the upload.
