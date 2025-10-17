From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: fix cmake 4 compatibility
Date: Fri, 17 Oct 2025 12:28:30 +0000
Message-ID: <452907.c3415370677@nixpkgs.nixlore.dev>
In-Reply-To: <452907@nixpkgs.nixlore.dev>
References: <452907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452907#issuecomment-3415370677
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it was failing in the first place.
As [upstream](https://github.com/kaldi-asr/kaldi/blob/master/CMakeLists.txt#L1) already contains something like `cmake_minimum_required(VERSION 3.18)`.

Edit:
It's failing because the [version of openfst](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ka/kaldi/package.nix#L73) used in passthru has [no `cmake_minimum_required` ](https://github.com/kkm000/openfst/blob/338225416178ac36b8002d70387f5556e44c8d05/CMakeLists.txt).
