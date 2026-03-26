From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.23.2 -> 1.28.0
Date: Thu, 26 Mar 2026 13:30:09 +0000
Message-ID: <501677.rc2994911811@nixpkgs.nixlore.dev>
In-Reply-To: <501677.patch.d9b7c69c3d23@nixpkgs.nixlore.dev>
References: <501677@nixpkgs.nixlore.dev> <501677.patch.d9b7c69c3d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501677#discussion_r2994911811
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix

Your current implementation fails to initialize Linux automation, you can find the requirements [here](https://github.com/block/goose/blob/59a96c986fa4b75335f27e129f405f9164d2f0ed/crates/goose-mcp/src/computercontroller/platform/linux.rs#L81). Currently, we get the following when we launch a session:
```shell
❯ goose
◐  starting 7 extensions: tom, apps, todo, analyze, Extension Manager, memory, computercontroller                                              Warning: Failed to initialize Linux automation: Required dependency 'python3' not found

    __( O)>  ● new session · ollama qwen2.5-coder:32b
   \____)    20260326_8 · /data/nvme0/can/Projects/canix
     L L     goose is ready
```
