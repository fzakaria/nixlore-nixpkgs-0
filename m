From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: make the vendored botocore prefer the system CA bundle
Date: Fri, 30 Oct 2026 13:26:37 +0000
Message-ID: <580303.rc4424100899@nixpkgs.nixlore.dev>
In-Reply-To: <580303.patch.94e001bef8f3@nixpkgs.nixlore.dev>
References: <580303@nixpkgs.nixlore.dev> <580303.patch.94e001bef8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580303#discussion_r4424100899
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli2/system-ca-bundle.py b/pkgs/by-name/aw/awscli2/system-ca-bundle.py
> @@ -0,0 +1,15 @@
> +
> +# appended to awscli/botocore/httpsession.py by nixpkgs
> +_nix_upstream_where = where
> +
> +
> +def where():
> +    for path in (
> +        os.environ.get("NIX_SSL_CERT_FILE"),

**[davegallant-pr-review-bot]** Non-blocking: NIX_SSL_CERT_FILE wins over SSL_CERT_FILE here. SSL_CERT_FILE is the user-controlled, curl/OpenSSL-standard variable, so arguably it should come first. This matches master, so a follow-up there is fine.
