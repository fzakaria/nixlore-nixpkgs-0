From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: 5.9.1 -> 5.9.2
Date: Mon, 13 Jul 2026 12:09:56 +0000
Message-ID: <541282.c4957782418@nixpkgs.nixlore.dev>
In-Reply-To: <541282@nixpkgs.nixlore.dev>
References: <541282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541282#issuecomment-4957782418
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - bambuddy succeeds on hydra: false
 - python313Packages.emmiai-noether succeeds on hydra: false
 - python313Packages.fast-simplification succeeds on hydra: false
 - python313Packages.gstools succeeds on hydra: false
 - python313Packages.pykrige succeeds on hydra: false
 - python313Packages.pyvista succeeds on hydra: false
 - python314Packages.emmiai-noether succeeds on hydra: false
 - python314Packages.fast-simplification succeeds on hydra: false
 - python314Packages.gstools succeeds on hydra: false
 - python314Packages.pykrige succeeds on hydra: false
 - python314Packages.pyvista succeeds on hydra: false

So the only reported regressions are:

 - ha-mcp succeeds on hydra: true
 - mcp-nixos succeeds on hydra: true
 - oterm succeeds on hydra: true
 - python313Packages.fastmcp succeeds on hydra: true
 - python313Packages.pylitterbot succeeds on hydra: true
 - python314Packages.fastmcp succeeds on hydra: true
 - python314Packages.pylitterbot succeeds on hydra: true
 - music-assistant succeeds on hydra: true
 - tests.home-assistant-components.litterrobot succeeds on hydra: true

But none of them directly depends on `zsh` - they all depend on `python31{3,4}Packages.fastmcp` which fails with:
```
==================================== ERRORS ====================================
__ ERROR at setup of TestSupabaseProviderIntegration.test_unauthorized_access __
[gw2] linux -- Python 3.14.6 /nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14

    @pytest.fixture
    def mcp_server_url() -> Generator[str]:
>       with run_server_in_process(run_mcp_server) as url:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/server/auth/providers/test_supabase.py:180: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/contextlib.py:141: in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

server_fn = <function run_mcp_server at 0x7fffe7954b40>
provide_host_and_port = True, host = '127.0.0.1', port = 54449, args = ()
kwargs = {'host': '127.0.0.1', 'port': 54449}
proc = <Process name='Process-1' pid=726 parent=291 started daemon>
max_attempts = 30, attempt = 30
s = <socket.socket [closed] fd=-1, family=2, type=1, proto=0>

    @contextmanager
    def run_server_in_process(
        server_fn: Callable[..., None],
        *args: Any,
        provide_host_and_port: bool = True,
        host: str = "127.0.0.1",
        port: int | None = None,
        **kwargs: Any,
    ) -> Generator[str, None, None]:
        """
        Context manager that runs a FastMCP server in a separate process and
        returns the server URL. When the context manager is exited, the server process is killed.
    
        Args:
            server_fn: The function that runs a FastMCP server. FastMCP servers are
                not pickleable, so we need a function that creates and runs one.
            *args: Arguments to pass to the server function.
            provide_host_and_port: Whether to provide the host and port to the server function as kwargs.
            host: Host to bind the server to (default: "127.0.0.1").
            port: Port to bind the server to (default: find available port).
            **kwargs: Keyword arguments to pass to the server function.
    
        Returns:
            The server URL.
        """
        # Use provided port or find an available one
        if port is None:
            port = find_available_port()
    
        if provide_host_and_port:
            kwargs |= {"host": host, "port": port}
    
        proc = multiprocessing.Process(
            target=server_fn, args=args, kwargs=kwargs, daemon=True
        )
        proc.start()
    
        # Wait for server to be running
        max_attempts = 30
        attempt = 0
        while attempt < max_attempts and proc.is_alive():
            try:
                with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
                    s.connect((host, port))
                    break
            except ConnectionRefusedError:
                if attempt < 5:
                    time.sleep(0.05)
                elif attempt < 15:
                    time.sleep(0.1)
                else:
                    time.sleep(0.2)
                attempt += 1
        else:
>           raise RuntimeError(f"Server failed to start after {max_attempts} attempts")
E           RuntimeError: Server failed to start after 30 attempts

fastmcp_slim/fastmcp/utilities/tests.py:128: RuntimeError
=============================== warnings summary ===============================
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
../../nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
  /nix/store/16b7qk569x4v836n226vl7kyxlq4ly9f-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: env
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

../../nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43
../../nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43
../../nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43
../../nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43
../../nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43
../../nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43
  /nix/store/wxg4x5w9frqnpq6c2ll0ds93mjgb11mb-python3.14-google-genai-1.67.0/lib/python3.14/site-packages/google/genai/types.py:43: DeprecationWarning: '_UnionGenericAlias' is deprecated and slated for removal in Python 3.17
    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

tests/server/auth/providers/test_auth0.py: 2 warnings
tests/server/auth/providers/test_aws.py: 5 warnings
tests/server/auth/providers/test_azure_scopes.py: 7 warnings
  <@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee2b0a90>:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/providers/test_http_client.py::TestProviderHttpClientPassthrough::test_github_provider_threads_http_client
tests/server/auth/providers/test_http_client.py::TestProviderHttpClientPassthrough::test_discord_provider_threads_http_client
tests/server/auth/providers/test_http_client.py::TestProviderHttpClientPassthrough::test_google_provider_threads_http_client
tests/server/auth/providers/test_http_client.py::TestProviderHttpClientPassthrough::test_workos_provider_threads_http_client
tests/server/auth/providers/test_http_client.py::TestProviderHttpClientPassthrough::test_azure_provider_threads_http_client
  <@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee2aca90>:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

tests/server/auth/test_oidc_proxy.py: 10 warnings
tests/server/auth/test_oidc_proxy_token.py: 12 warnings
  <@beartype(key_value.aio.stores.base.BaseStore._warn_about_stability) at 0x7fffee2b4a90>:13: UserWarning: A configured store is unstable and may change in a backwards incompatible way. Use at your own risk.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/server/auth/providers/test_supabase.py::TestSupabaseProviderIntegration::test_unauthorized_access - RuntimeError: Server failed to start after 30 attempts
```
So I can't believe this is an issue with ZSH.
