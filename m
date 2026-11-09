From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: 0.1.808-beta -> 0.1.916-beta, build from source
Date: Mon, 09 Nov 2026 23:29:55 +0000
Message-ID: <579264.r5834345914@nixpkgs.nixlore.dev>
In-Reply-To: <579264@nixpkgs.nixlore.dev>
References: <579264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579264#pullrequestreview-5834345914
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys,

I ran `nixpkgs-review` locally on this PR and the build fails:

```
AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
```

For what I understand, nixpkgs' Rust infra forces `aws-lc-sys` to link the system AWS-LC, so the package needs to provide it. I think you could simply add `aws-lc` to `buildInputs` since `pkg-config` is already in your `nativeBuildInputs`.

I can re-run nixpkgs-review once you push.
