From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 17:20:36 +0000
Message-ID: <466404.c3592883298@nixpkgs.nixlore.dev>
In-Reply-To: <466404@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#issuecomment-3592883298
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying it will give an error: "cannot find uzdoom.pk3". In order to run binary from `$out/bin` you need to `chdir` into `$out/Applications/uzdoom.app/Contents/MacOS/`. Here's correct patch:
[makeWrapper.patch](https://github.com/user-attachments/files/23840930/makeWrapper.patch)

By the way, it has the same error as I've got a time ago from `GZDoom`:
```
>>>>>>>>>>>> Received AL error Invalid Operation (0xa004), oalsound.cpp:1006
>>>>>>>>>>>> Received AL error Invalid Operation (0xa004), oalsound.cpp:1006
```

Results in no sound at all, though the game is working
