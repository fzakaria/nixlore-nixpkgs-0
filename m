From: "Daniel Fahey" <daniel.fahey@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: fix CPU build with upstream oneDNN patches
Date: Thu, 09 Oct 2025 17:17:45 +0000
Message-ID: <450369.patch.611817546e79@nixpkgs.nixlore.dev>
In-Reply-To: <450369@nixpkgs.nixlore.dev>
References: <450369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450369/commits/611817546e79f9d9978b6054125074de6ef00099
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add upstream patches from vLLM that properly handle oneDNN integration for CPU builds, see https://github.com/vllm-project/vllm/pull/26401
- Set `FETCHCONTENT_SOURCE_DIR_ONEDNN` via environment variable to `oneDNN.src` instead of using cmake flag with `lib.getDev oneDNN`
- Remove unused `pythonOlder` import
- Remove broken flag for CPU support
---
[nixlore: this commit changes 49172 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/611817546e79f9d9978b6054125074de6ef00099.patch
