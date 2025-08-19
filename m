From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 19 Aug 2025 06:10:21 +0000
Message-ID: <434438.c3199334262@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-3199334262
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kpbaks Does this look okay to you? I also had issues with `versionCheckHook`, any ideal on how to work around it?

Yes LGTM. I have not come up with a way to solve the issue with `versionCheckHook`. My only hunch is that the [`version()`](https://github.com/plp13/qman/blob/2b0ff430c5df51ead36f7df6bae3171800364add/src/program.c#L1048) function in the `qman` codebase outputs a string array of `wchar_t` and not `char`. But when I run
```bash
[[ $(qman --version) =~ "1.5.0" ]] && echo "matches"
```

it matches. Let's just leave it out for now.
