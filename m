From: "jadeezomg" <jadeezomg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 25 May 2026 23:26:30 +0000
Message-ID: <507754.c4537984097@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4537984097
X-GitHub-Login: jadeezomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > replacing whisper-vulkan with whisper-cpp fixes the build.
> 
> Replacing where? In the cargo.toml?
> 
> Thank you for the report! Wasn't seeing this on darwin.

Yep, in the cargo.toml

like this: 

```
  handyCpuOnly = (inputs.handy.legacyPackages.${pkgs.stdenv.hostPlatform.system}.handy).overrideAttrs (old: {
    postPatch =
      (old.postPatch or "")
      + ''
        substituteInPlace src-tauri/Cargo.toml \
          --replace-fail \
            'transcribe-rs = { version = "0.3.3", features = ["whisper-vulkan"] }' \
            'transcribe-rs = { version = "0.3.3", features = ["whisper-cpp"] }'
      '';
  });
```
