From: "MasterEvarior" <MasterEvarior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: 1.4.1 -> 1.5.1
Date: Sun, 25 Jan 2026 14:17:38 +0000
Message-ID: <482827.c3796729967@nixpkgs.nixlore.dev>
In-Reply-To: <482827@nixpkgs.nixlore.dev>
References: <482827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482827#issuecomment-3796729967
X-GitHub-Login: MasterEvarior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddogfoodd @sumnerevans So I've ran a couple of builds to see if there is any sort of pattern I can pin down. These are the results:

| Build                                                                        | x86_64-linux | aarch64-linux | x86_64-darwin | aarch64-darwin |
|------------------------------------------------------------------------------|--------------|---------------|---------------|----------------|
| https://github.com/MasterEvarior/nixpkgs-review-gha/actions/runs/21292116639 | ✅            | ✅             | ❌             | ✅              |
| https://github.com/MasterEvarior/nixpkgs-review-gha/actions/runs/21333529635 | ✅            | ❌             | ✅             | ✅              |
| https://github.com/MasterEvarior/nixpkgs-review-gha/actions/runs/21332874890 | ✅            | ✅             | ❌             | ❌              |
| https://github.com/MasterEvarior/nixpkgs-review-gha/actions/runs/21333527587 | ✅            | ✅             | ✅             | ✅              |
| https://github.com/MasterEvarior/nixpkgs-review-gha/actions/runs/21333207840 | ✅            | ✅             | ✅             | ❌              |
| https://github.com/MasterEvarior/nixpkgs-review-gha/actions/runs/21333164842 | ✅            | ❌             | ✅             | ✅              |

For me there seems to be no rhyme or reason as to why the build sometimes fails and sometimes does not. It does not seem to be depedant on architecture and/or OS.

Sadly running the builds with GHA does not provide any meaningful logs, so I am going to have to test some more manually. 

 In the meantime, I am not sure how to proceed with this PR. Should this be merged despite the sporadic build failures or not? In the coming two weeks I am not going to be able to spend large amounts of time to debug this, as I have other deadlines to attend to :(

Edit: After building it a couple of times locally, I cannot seem to reproduce this on my `x86_64-linux` sytem.
