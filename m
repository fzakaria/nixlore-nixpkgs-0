From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Mon, 11 Aug 2025 15:35:50 +0000
Message-ID: <431820.c3175390808@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3175390808
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm OK I thought there was a way to load a DLL without an import library and without `LoadLibrary` dynamic loading. If there isn't then....

- On one hand, I am getting more sympathetic that the location of the DLLs just doesn't matter as much as I thought, as the vast majority of the action at build time will involve import libraries

- On the other hand, if it really doesn't matter, than not trying to patch any build system and just doing `moveToOutput` to move DLLs around, and then symlink them back, really ought to just work?

It seems that regardless of where we put the DLLs though, we really do want the import libraries in `dev` not `out`.
