From: "Sittymin" <Sittymin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Tue, 15 Sep 2026 09:37:26 +0000
Message-ID: <541907.c5677995564@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5677995564
X-GitHub-Login: Sittymin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is strange. I can actually select OneAPI as the rendering device:

```
$ blender -b --python-expr "import bpy;p=bpy.context.preferences.addons['cycles'].preferences;p.refresh_devices();print([(d.name,d.type) for d in p.devices])"
Blender 5.2.1 LTS
00:00.765  cycles           | WARNING CUEW initialization failed: Error opening the library
[('Intel(R) Arc(TM) A770 Graphics', 'ONEAPI'), ('13th Gen Intel Core i5-13400F', 'CPU')]

Blender quit
```

I don’t think the issue is with the packaging. It’s more likely related to the runtime environment, though I’m not sure what other configurations might be interfering.

Which GPU are you testing on?
