From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Thu, 05 Nov 2026 16:27:50 +0000
Message-ID: <569784.rc4483067594@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4461396619@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4461396619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4483067594
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,296 @@
> [...]
> +    export HEADROOM_ALLOWED_BASE_URLS=httpbin.org,api.deepseek.com,opencode.ai,api.githubcopilot.com
> +
> +    # Use LiteLLM's bundled price map; the test sandbox has no network access.
> +    export LITELLM_LOCAL_MODEL_COST_MAP=True
> +
> +    # The source package is needed by tests that load files directly by path.
> +    # Extract only maturin's platform-specific native module from the wheel.
> +    unzip -j "$dist"/*.whl 'headroom/_core.*' -d headroom

So I could remove the headroom directory, then symlink the generated one, and apply this patch which seems to work too, but then it is one more patch that we need to maintain:

```patch
--- a/tests/test_cli/test_init_cli.py                                                   
+++ b/tests/test_cli/test_init_cli.py                                                   
@@ -1144,11 +1144,15 @@ def test_resolve_copilot_env_supports_anthropic(monkeypatch) -> None:
     }                                                                                  
                                                                               
                                                                               
-def test_marketplace_source_prefers_repo_checkout(monkeypatch) -> None:
+def test_marketplace_source_prefers_repo_checkout(monkeypatch, tmp_path: Path) -> None:
     init_cli, _ = _load_init_module(monkeypatch)                              
     monkeypatch.delenv("HEADROOM_MARKETPLACE_SOURCE", raising=False)
+    monkeypatch.setattr(init_cli, "__file__", str(tmp_path / "headroom" / "cli" / "init.py"))
+    marketplace = tmp_path / ".claude-plugin"
+    marketplace.mkdir()                                                
+    (marketplace / "marketplace.json").touch()                                                                                                                                                                                                                                                        
                                                                                                                                                                                                                                                                                                       
-    assert init_cli._marketplace_source() == str(Path(init_cli.__file__).resolve().parents[2])                                                                                                                                                                                                        
+    assert init_cli._marketplace_source() == str(tmp_path)                                                                                                                                                                       
                                                                               
                                                                               
 def test_run_checked_raises_on_failure(monkeypatch) -> None:                  
--- a/tests/test_mcp_registry/test_server_json.py                              
+++ b/tests/test_mcp_registry/test_server_json.py                              
@@ -5,6 +5,9 @@ from __future__ import annotations                                       
 import json                                                                             
 from pathlib import Path                                                      
                                                                                  
+import pytest                                                                                                                                                                                                                                                                                         
+import headroom.mcp_registry.server_json as server_json                                                                                                                                                                                                                                               
+                                                                                                                                                                                                                                                                                                      
 from headroom.mcp_registry import build_server_json, render_server_json                                                                                                                                                                                                                               
 from headroom.mcp_registry.install import build_headroom_spec                                                                                                                                                                                                                                         
 from headroom.mcp_registry.server_json import (                               
@@ -22,6 +25,11 @@ from headroom.mcp_registry.server_json import (                                                                                                                                                                                                                                     
 PROJECT_ROOT = Path(__file__).resolve().parents[2]                                                                                                                                                                                                                                                    
                                                                                                                                                                                                                                                                                                       
                                                                                                                                                                                                                                  
+@pytest.fixture(autouse=True)                                                           
+def _use_source_project_metadata(monkeypatch) -> None:                                  
+    monkeypatch.setattr(server_json, "_project_root", lambda: PROJECT_ROOT)             
+                                                                                 
+                                                                                 
 def test_build_server_json_uses_project_metadata() -> None:        
     metadata = load_project_metadata()                                                                                                                                                                                                                                                                
     descriptor = build_server_json(metadata)                                                                                                                                                                                                                                                          
```
