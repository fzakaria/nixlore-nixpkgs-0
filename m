From: "erdosxx" <erdosxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.14-posthog-7.71.0.drv
Date: Sun, 01 Nov 2026 09:17:41 +0000
Message-ID: <581042.c6556009442@nixpkgs.nixlore.dev>
In-Reply-To: <581042@nixpkgs.nixlore.dev>
References: <581042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581042#issuecomment-6556009442
X-GitHub-Login: erdosxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The cause of error
open-webui 0.12.3 still expects the legacy mcp 1.x function name (streamablehttp_client). That is why
posthog which still depends to mcp 1.x gives the error message.
In mcp 2.x (Nixpkgs currently uses mcp 2.3.0), the function was renamed from streamablehttp_client to
 streamable_http_client.

Interim solution for this is using overlay as following.
```nix
  python314 = prev.python314.override {
    packageOverrides = pfinal: pprev: {
      posthog = pprev.posthog.overridePythonAttrs (old: {
        meta =
          old.meta
          // {
            broken = false;
          };
        doCheck = false;
      });

      mcp = pprev.mcp.overridePythonAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            echo "streamablehttp_client = streamable_http_client" >> src/mcp/client/streamable_http.py
          '';
        doCheck = false;
      });
    };
  };
```
