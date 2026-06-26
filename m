From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Fri, 26 Jun 2026 02:13:19 +0000
Message-ID: <535046.c4805810801@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#issuecomment-4805810801
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nearly everything builds fine, except:
1. `python3Packages.torchaudio`: hangs after finishing the Python tests (usually an unclosed async loop)
2. `python3Packages.skorch`: remove `badPlatforms`
3. `python3Packages.torchmd-net`: disable `test_dummy_train` for Darwin ("not implemented for the MPS device")

If you want to go ahead, mark `torchaudio` as broken on Darwin and I can bisect the tests tomorrow. (It's been a long day and  have no brain left.)
