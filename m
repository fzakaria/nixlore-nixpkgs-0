From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Sun, 09 Aug 2026 16:20:49 +0000
Message-ID: <550828.rc3744435034@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r3744435034
X-GitHub-Login: Lyndeno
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

The purpose of this is not immediately obvious to me. Maybe add a comment?
