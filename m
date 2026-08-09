From: "LilDojd" <LilDojd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Sun, 09 Aug 2026 18:53:00 +0000
Message-ID: <550828.rc3744870731@nixpkgs.nixlore.dev>
In-Reply-To: <550828.rc3744435034@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.rc3744435034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r3744870731
X-GitHub-Login: LilDojd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      --replace-fail "/bin/cat" "cat"
> +
> +    substituteInPlace pkg/config/testdata/gitlab/raw/.gitlab-ci.yml \
> +      --replace-fail \
> +        "  - remote: 'https://gitlab.com/gitlab-org/frontend/untamper-my-lockfile/-/raw/main/templates/merge_request_pipelines.yml'" \
> +        "  - local: .gitlab/ci/untamper-my-lockfile.yml"
> +
> +    cat > pkg/config/testdata/gitlab/raw/.gitlab/ci/untamper-my-lockfile.yml <<'EOF'

Hi! Thank you for your review. I am not the maintainer of `glci`, and I poked around a bit in their tests. There is no flag to disable calling remote services in tests, so this is a workaround to replace remote test fixture with a local one for sandbox builds.

As for `preCheck` part, tests call `git rev-parse` and this is supposed to create a minimal needed .git state for tests to pass
