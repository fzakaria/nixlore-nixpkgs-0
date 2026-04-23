From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Thu, 23 Apr 2026 18:22:55 +0000
Message-ID: <491337.rc3132916192@nixpkgs.nixlore.dev>
In-Reply-To: <491337.patch.e9d5e30aaf95@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev> <491337.patch.e9d5e30aaf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#discussion_r3132916192
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio/package.nix b/pkgs/by-name/mi/minio/package.nix
> @@ -74,5 +74,8 @@ buildGoModule (finalAttrs: {
>      ];
>      license = lib.licenses.agpl3Plus;
>      mainProgram = "minio";
> +    knownVulnerabilities = [
> +      "minio has been abandoned by upstream and will be removed for 26.05. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."

```suggestion
      "minio has been abandoned by upstream and there are multiple unresolved security issues which won't be fixed. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."
```

Plans have changed and it won't be removed until after 26.05: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-4239723636

Also i think it's good to mention that there are active unresolved security issues and this isn't just a precautionary measure.
