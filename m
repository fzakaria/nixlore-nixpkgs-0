From: "changchinlan" <changchinlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.3-mathematical
Date: Tue, 14 Oct 2025 11:25:34 +0000
Message-ID: <451485.c3401329097@nixpkgs.nixlore.dev>
In-Reply-To: <451485@nixpkgs.nixlore.dev>
References: <451485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451485#issuecomment-3401329097
X-GitHub-Login: changchinlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick fix:
```nix
(self: super: {
  defaultGemConfig = super.defaultGemConfig // {
    mathematical = attrs: (
      (super.defaultGemConfig.mathematical attrs) // {
        CMAKE_POLICY_VERSION_MINIMUM = "3.6";
      }
    );
  };
})
```
