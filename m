From: "bgamari-positron" <bgamari-positron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksa: init at 2026.5.7.4397
Date: Thu, 26 Feb 2026 00:41:07 +0000
Message-ID: <492242.c3963146173@nixpkgs.nixlore.dev>
In-Reply-To: <492242@nixpkgs.nixlore.dev>
References: <492242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492242#issuecomment-3963146173
X-GitHub-Login: bgamari-positron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it looks like KSA now assumes that it can write relative to its executable path:
```
Unhandled exception. System.IO.IOException: Read-only file system : '/nix/store/0c2463iw8c2dja8n9f1m4cbq0cjaa101-ksa-2026.2.35.3667/share/ksa/My Games'
   at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.Directory.CreateDirectory(String path)
   at KSA.Program..ctor(IReadOnlyList`1 inArgs)
   at KSA.Program.Main(String[] inArgs)
