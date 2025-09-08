From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.28.1 -> 0.33.0
Date: Mon, 08 Sep 2025 18:17:33 +0000
Message-ID: <441113.c3267400430@nixpkgs.nixlore.dev>
In-Reply-To: <441113@nixpkgs.nixlore.dev>
References: <441113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441113#issuecomment-3267400430
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the default interpreter to `nativeCheckInputs` doesn't seem too bad.

It's the test that depends on python, not the actual program, right?

If not, you would see issues at runtime when there's no python on the PATH. In that case I would expect you to need to add python to the app's PATH via a wrapper.

Details

Looks like it's common to create wrappers that run a python script using the interpreter:
```
makeWrapper ${lib.getExe python3}
```
I guess it'd be reasonable to do something similar with adding it to the PATH?
```
--prefix PATH : ${lib.makeBinPath [ python3 ]
```
