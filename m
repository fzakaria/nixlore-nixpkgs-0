From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Thu, 26 Feb 2026 20:52:03 +0000
Message-ID: <494483.c3969165347@nixpkgs.nixlore.dev>
In-Reply-To: <494483@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#issuecomment-3969165347
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:

- Last time this came up, I thought updating to python 3.14 was going to be tricky, but it turns out speechd was the only package that needed some massaging.
- I tested the speech feature, and it seems to work. Calibre doesn't use the piper-tts python module, so there's no need to rebuild piper-tts for python3.14. In fact, piper-tts _doesn't_ build for python3.14 because it depends on `aws-sam-translator` which doesn't build on python3.14.
- This PR is affected by https://github.com/NixOS/nixpkgs/issues/493843 and won't build until https://github.com/NixOS/nixpkgs/pull/493988 lands on master.
