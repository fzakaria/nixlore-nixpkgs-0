From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: incus
Date: Sun, 03 May 2026 11:34:19 +0000
Message-ID: <516070.c4366068960@nixpkgs.nixlore.dev>
In-Reply-To: <516070@nixpkgs.nixlore.dev>
References: <516070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516070#issuecomment-4366068960
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, might've been better to do something like:
```nix
default =
  if lib.versionAtLeast config.system.stateVersion "26.11" then
    false
  else
    throw "Minio is marked as insecure, set `virtualisation.incus.bucketSupport` to `false` explicitly if you want to continue without Minio support in Incus, and to `true` if you want to continue using minio as-is, in which case you'd also need `nixpkgs.config.permittedInsecurePackages = [ \"${pkgs.minio.name}\" ];`";
```

, but that's too late of course 😅 . I just also hit this on my weekly updates, but thanks for the hotfix at least!
