From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: add man output
Date: Tue, 11 Nov 2025 19:58:03 +0000
Message-ID: <460510.rc2515558177@nixpkgs.nixlore.dev>
In-Reply-To: <460510.patch.20384a7f4e36@nixpkgs.nixlore.dev>
References: <460510@nixpkgs.nixlore.dev> <460510.patch.20384a7f4e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460510#discussion_r2515558177
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix

This links the `man` output content:
```suggestion
    ${lib.concatMapStrings (outputName: ''
      mkdir -p "$${outputName}"
      lndir "${timeshift-unwrapped}" "$${outputName}"
    '') timeshift-unwrapped.outputs}
```
