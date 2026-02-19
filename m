From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Thu, 19 Feb 2026 19:07:27 +0000
Message-ID: <491472.c3929339234@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3929339234
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on Darwin:

```sh
Check whether the following modules can be imported: argostranslate argostranslate.translate
/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13: No module named pip
```

I suspect `pip` is listed in the requirements; it shouldn't be. If so, you can use `pythonRemoveDeps`
