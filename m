From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.njs,nixosTests.nginx-njs: support qjs
Date: Mon, 23 Feb 2026 18:27:40 +0000
Message-ID: <493369.c3946530315@nixpkgs.nixlore.dev>
In-Reply-To: <493369@nixpkgs.nixlore.dev>
References: <493369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493369#issuecomment-3946530315
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did check this, and indeed, QJS has worked ✅

Although during build I have noticed this error:

```
       error: Package ‘quickjs-2025-09-13-2’ in /nix/store/c3asdlbngd0kfjwrgq7jdb8l5s4k6b6n-source/pkgs/by-name/qu/quickjs/package.nix:94 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2026-1144
        - CVE-2026-1145
```

I had to do this to check functionality:

```
config.permittedInsecurePackages = [ "quickjs-2025-09-13-2" ];
```

Which is okay for testing purposes, but I guess maybe quickjs has to be updated in Nixpkgs as in https://github.com/bellard/quickjs/commits/master we can see the latest is:

- Dec 22, 2025

Which is months newer and probably has this issue solved.

Feel free to ping me in another PR if you're going to update it, I will check it too.

Thanks.
