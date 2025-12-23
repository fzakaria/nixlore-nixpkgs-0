From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildHomeAssistantComponent: run manifestRequirementsCheckHook independently of checkPhase
Date: Tue, 23 Dec 2025 09:43:53 +0000
Message-ID: <467204.rc2642601799@nixpkgs.nixlore.dev>
In-Reply-To: <467204.patch.9dcea72b22ff@nixpkgs.nixlore.dev>
References: <467204@nixpkgs.nixlore.dev> <467204.patch.9dcea72b22ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467204#discussion_r2642601799
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/build-custom-component/default.nix b/pkgs/servers/home-assistant/build-custom-component/default.nix

@dotlambda: I believe this change is needed:

```suggestion
    "nativeBuildInputs"
```

Without this change, `nativeCheckInputs` will be ignored and tests won't run. In other words, I think all custom component tests are now disabled.
