From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mistral-vibe
Date: Sun, 25 Oct 2026 17:53:29 +0000
Message-ID: <567218.c6401090338@nixpkgs.nixlore.dev>
In-Reply-To: <567218@nixpkgs.nixlore.dev>
References: <567218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567218#issuecomment-6401090338
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With vibe 3.0.1 I have more failures:
```
mistral-vibe> =================================== FAILURES ===================================
mistral-vibe> _ TestRefreshAwareProviderThroughHttpxFlow.test_expired_stored_token_is_refreshed_before_mcp_request _
mistral-vibe> [gw0] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestRefreshAwareProviderThroughHttpxFlow object at 0x7fffe42c6990>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdecf2430>
mistral-vibe>
mistral-vibe>     @respx.mock
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_expired_stored_token_is_refreshed_before_mcp_request(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         provider = self._armed_provider(memory_keyring)
mistral-vibe>         storage = KeyringTokenStorage(alias="sentry")
mistral-vibe>         client_info = provider.context.client_info
mistral-vibe>         assert client_info is not None
mistral-vibe>         await storage.set_client_info(client_info)
mistral-vibe>         with patch("vibe.core.auth.mcp_oauth.time.time", return_value=1000):
mistral-vibe>             await storage.set_tokens(
mistral-vibe>                 OAuthToken(
mistral-vibe>                     access_token="EXPIRED", expires_in=3600, refresh_token="REFRESH"
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>         provider.context.current_tokens = None
mistral-vibe>         provider.context.client_info = None
mistral-vibe>         provider.context.token_expiry_time = None
mistral-vibe>         provider._initialized = False
mistral-vibe>         refresh = respx.post("https://mcp.sentry.dev/token").mock(
mistral-vibe>             return_value=httpx.Response(
mistral-vibe>                 200,
mistral-vibe>                 json={
mistral-vibe>                     "access_token": "FRESH",
mistral-vibe>                     "token_type": "Bearer",
mistral-vibe>                     "expires_in": 3600,
mistral-vibe>                     "refresh_token": "NEXT_REFRESH",
mistral-vibe>                 },
mistral-vibe>             )
mistral-vibe>         )
mistral-vibe>         mcp_request = respx.get("https://mcp.sentry.dev/mcp").mock(
mistral-vibe>             return_value=httpx.Response(200)
mistral-vibe>         )
mistral-vibe>
mistral-vibe>         with patch("vibe.core.auth.mcp_oauth.time.time", return_value=5000):
mistral-vibe> >           await self._drive_refresh(provider)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:975:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:937: in _drive_refresh
mistral-vibe>     await client.get("https://mcp.sentry.dev/mcp", auth=provider)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1768: in get
mistral-vibe>     return await self.request(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1540: in request
mistral-vibe>     return await self.send(request, auth=auth, follow_redirects=follow_redirects)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1627: in send
mistral-vibe>     auth = self._build_request_auth(request, auth)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:463: in _build_request_auth
mistral-vibe>     self._auth if isinstance(auth, UseClientDefault) else self._build_auth(auth)
mistral-vibe>                                                           ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <httpx.AsyncClient object at 0x7fffe43ff050>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe07c3750>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe07c3750>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestRefreshAwareProviderThroughHttpxFlow.test_live_invalid_grant_clears_tokens _
mistral-vibe> [gw5] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestRefreshAwareProviderThroughHttpxFlow object at 0x7fffe44620d0>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffe29d7390>
mistral-vibe>
mistral-vibe>     @respx.mock
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_live_invalid_grant_clears_tokens(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         respx.post("https://mcp.sentry.dev/token").mock(
mistral-vibe>             return_value=httpx.Response(
mistral-vibe>                 400, json={"error": "invalid_grant", "error_description": "revoked"}
mistral-vibe>             )
mistral-vibe>         )
mistral-vibe>         provider = self._armed_provider(memory_keyring)
mistral-vibe>
mistral-vibe>         with pytest.raises(MCPOAuthInvalidGrant):
mistral-vibe> >           await self._drive_refresh(provider)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:993:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:937: in _drive_refresh
mistral-vibe>     await client.get("https://mcp.sentry.dev/mcp", auth=provider)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1768: in get
mistral-vibe>     return await self.request(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1540: in request
mistral-vibe>     return await self.send(request, auth=auth, follow_redirects=follow_redirects)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1627: in send
mistral-vibe>     auth = self._build_request_auth(request, auth)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:463: in _build_request_auth
mistral-vibe>     self._auth if isinstance(auth, UseClientDefault) else self._build_auth(auth)
mistral-vibe>                                                           ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <httpx.AsyncClient object at 0x7fffe0b67d10>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe3e574d0>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe3e574d0>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestRefreshAwareProviderThroughHttpxFlow.test_live_server_5xx_is_transient_and_keeps_tokens _
mistral-vibe> [gw0] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestRefreshAwareProviderThroughHttpxFlow object at 0x7fffdf955ba0>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdecded00>
mistral-vibe>
mistral-vibe>     @respx.mock
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_live_server_5xx_is_transient_and_keeps_tokens(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         respx.post("https://mcp.sentry.dev/token").mock(
mistral-vibe>             return_value=httpx.Response(503, text="upstream unavailable")
mistral-vibe>         )
mistral-vibe>         provider = self._armed_provider(memory_keyring)
mistral-vibe>
mistral-vibe>         with pytest.raises(MCPOAuthTransientRefreshError):
mistral-vibe> >           await self._drive_refresh(provider)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1008:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:937: in _drive_refresh
mistral-vibe>     await client.get("https://mcp.sentry.dev/mcp", auth=provider)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1768: in get
mistral-vibe>     return await self.request(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1540: in request
mistral-vibe>     return await self.send(request, auth=auth, follow_redirects=follow_redirects)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1627: in send
mistral-vibe>     auth = self._build_request_auth(request, auth)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:463: in _build_request_auth
mistral-vibe>     self._auth if isinstance(auth, UseClientDefault) else self._build_auth(auth)
mistral-vibe>                                                           ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <httpx.AsyncClient object at 0x7fffdeb74410>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe07c1450>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe07c1450>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestRefreshAwareProviderThroughHttpxFlow.test_live_malformed_body_is_transient_and_keeps_tokens _
mistral-vibe> [gw5] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestRefreshAwareProviderThroughHttpxFlow object at 0x7fffe424eb10>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdc160f50>
mistral-vibe>
mistral-vibe>     @respx.mock
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_live_malformed_body_is_transient_and_keeps_tokens(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         respx.post("https://mcp.sentry.dev/token").mock(
mistral-vibe>             return_value=httpx.Response(400, text="<html>not json</html>")
mistral-vibe>         )
mistral-vibe>         provider = self._armed_provider(memory_keyring)
mistral-vibe>
mistral-vibe>         with pytest.raises(MCPOAuthTransientRefreshError):
mistral-vibe> >           await self._drive_refresh(provider)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1024:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:937: in _drive_refresh
mistral-vibe>     await client.get("https://mcp.sentry.dev/mcp", auth=provider)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1768: in get
mistral-vibe>     return await self.request(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1540: in request
mistral-vibe>     return await self.send(request, auth=auth, follow_redirects=follow_redirects)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1627: in send
mistral-vibe>     auth = self._build_request_auth(request, auth)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:463: in _build_request_auth
mistral-vibe>     self._auth if isinstance(auth, UseClientDefault) else self._build_auth(auth)
mistral-vibe>                                                           ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <httpx.AsyncClient object at 0x7fffdc154a10>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe3e56a80>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe3e56a80>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestRefreshAwareProviderThroughHttpxFlow.test_live_non_invalid_grant_oauth_error_is_transient _
mistral-vibe> [gw0] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestRefreshAwareProviderThroughHttpxFlow object at 0x7fffe42db410>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdeb74590>
mistral-vibe>
mistral-vibe>     @respx.mock
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_live_non_invalid_grant_oauth_error_is_transient(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         respx.post("https://mcp.sentry.dev/token").mock(
mistral-vibe>             return_value=httpx.Response(400, json={"error": "temporarily_unavailable"})
mistral-vibe>         )
mistral-vibe>         provider = self._armed_provider(memory_keyring)
mistral-vibe>
mistral-vibe>         with pytest.raises(MCPOAuthTransientRefreshError):
mistral-vibe> >           await self._drive_refresh(provider)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1040:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:937: in _drive_refresh
mistral-vibe>     await client.get("https://mcp.sentry.dev/mcp", auth=provider)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1768: in get
mistral-vibe>     return await self.request(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1540: in request
mistral-vibe>     return await self.send(request, auth=auth, follow_redirects=follow_redirects)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1627: in send
mistral-vibe>     auth = self._build_request_auth(request, auth)
mistral-vibe>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:463: in _build_request_auth
mistral-vibe>     self._auth if isinstance(auth, UseClientDefault) else self._build_auth(auth)
mistral-vibe>                                                           ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <httpx.AsyncClient object at 0x7fffdeb74350>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe26d4b00>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe26d4b00>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _____ TestPerformOAuthLogin.test_full_flow_persists_tokens_and_fingerprint _____
mistral-vibe> [gw5] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestPerformOAuthLogin object at 0x7fffdf84bbf0>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdc1d5590>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_full_flow_persists_tokens_and_fingerprint(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         port = _free_port()
mistral-vibe>         server_url = "https://mcp.example.com/mcp"
mistral-vibe>         as_url = "https://as.example.com"
mistral-vibe>         srv = _oauth_server(
mistral-vibe>             name="demo", url=server_url, scopes=["read"], redirect_port=port
mistral-vibe>         )
mistral-vibe>
mistral-vibe>         async def on_url(url: str) -> None:
mistral-vibe>             qs = urllib.parse.urlparse(url).query
mistral-vibe>             state = urllib.parse.parse_qs(qs)["state"][0]
mistral-vibe>
mistral-vibe>             async def fire() -> None:
mistral-vibe>                 await _send_callback(port, f"code=THE_CODE&state={state}")
mistral-vibe>
mistral-vibe>             asyncio.get_event_loop().create_task(fire())
mistral-vibe>
mistral-vibe>         async with respx.mock(assert_all_called=False) as router:
mistral-vibe>             router.post(server_url).mock(side_effect=_mcp_responses())
mistral-vibe>             router.get(
mistral-vibe>                 "https://mcp.example.com/.well-known/oauth-protected-resource"
mistral-vibe>             ).mock(
mistral-vibe>                 return_value=httpx.Response(
mistral-vibe>                     200,
mistral-vibe>                     json={"resource": server_url, "authorization_servers": [as_url]},
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>             router.get(
mistral-vibe>                 "https://as.example.com/.well-known/oauth-authorization-server"
mistral-vibe>             ).mock(
mistral-vibe>                 return_value=httpx.Response(
mistral-vibe>                     200,
mistral-vibe>                     json={
mistral-vibe>                         "issuer": as_url,
mistral-vibe>                         "authorization_endpoint": f"{as_url}/authorize",
mistral-vibe>                         "token_endpoint": f"{as_url}/token",
mistral-vibe>                         "registration_endpoint": f"{as_url}/register",
mistral-vibe>                         "response_types_supported": ["code"],
mistral-vibe>                         "code_challenge_methods_supported": ["S256"],
mistral-vibe>                         "grant_types_supported": [
mistral-vibe>                             "authorization_code",
mistral-vibe>                             "refresh_token",
mistral-vibe>                         ],
mistral-vibe>                     },
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>             router.post(f"{as_url}/register").mock(
mistral-vibe>                 return_value=httpx.Response(
mistral-vibe>                     201,
mistral-vibe>                     json={
mistral-vibe>                         "client_id": "dcr-client-id",
mistral-vibe>                         "redirect_uris": [f"http://127.0.0.1:{port}/callback"],
mistral-vibe>                         "token_endpoint_auth_method": "none",
mistral-vibe>                         "grant_types": ["authorization_code", "refresh_token"],
mistral-vibe>                         "response_types": ["code"],
mistral-vibe>                     },
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>             router.post(f"{as_url}/token").mock(
mistral-vibe>                 return_value=httpx.Response(
mistral-vibe>                     200,
mistral-vibe>                     json={
mistral-vibe>                         "access_token": "ACCESS_TOKEN",
mistral-vibe>                         "token_type": "Bearer",
mistral-vibe>                         "expires_in": 3600,
mistral-vibe>                         "refresh_token": "REFRESH_TOKEN",
mistral-vibe>                         "scope": "read",
mistral-vibe>                     },
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>             router.route(host="127.0.0.1").pass_through()
mistral-vibe>
mistral-vibe> >           await perform_oauth_login(srv, on_url=on_url)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1325:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:676: in perform_oauth_login
mistral-vibe>     await _attempt_oauth_login(server, auth, on_url, declared)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:713: in _attempt_oauth_login
mistral-vibe>     await _request_oauth_login(server, provider, declared_headers)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:736: in _request_oauth_login
mistral-vibe>     async with VibeAsyncHTTPClient(
mistral-vibe> /build/source/vibe/utils/http.py:145: in __init__
mistral-vibe>     super().__init__(**kwargs)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1376: in __init__
mistral-vibe>     super().__init__(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:208: in __init__
mistral-vibe>     self._auth = self._build_auth(auth)
mistral-vibe>                  ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <vibe.utils.http.VibeAsyncHTTPClient object at 0x7fffdc155190>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffdc11d570>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffdc11d570>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestUnwrapOAuthRefreshError.test_streamable_http_stack_wraps_auth_flow_error _
mistral-vibe> [gw0] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestUnwrapOAuthRefreshError object at 0x7fffdf905480>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdeb74c50>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_streamable_http_stack_wraps_auth_flow_error(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         from vibe.core.tools.mcp.tools import list_tools_http
mistral-vibe>
mistral-vibe>         raised = MCPOAuthInvalidGrant(server_alias="linear", reason="invalid_grant")
mistral-vibe>
mistral-vibe>         class _RaisingAuth(httpx.Auth):
mistral-vibe>             requires_response_body = True
mistral-vibe>
mistral-vibe>             async def async_auth_flow(
mistral-vibe>                 self, request: httpx.Request
mistral-vibe>             ) -> AsyncGenerator[httpx.Request, httpx.Response]:
mistral-vibe>                 raise raised
mistral-vibe>                 yield request  # pragma: no cover
mistral-vibe>
mistral-vibe>         with pytest.raises(BaseException) as excinfo:
mistral-vibe>             await list_tools_http(
mistral-vibe>                 "https://mcp.example.com/mcp",
mistral-vibe>                 auth=_RaisingAuth(),
mistral-vibe>                 startup_timeout_sec=5,
mistral-vibe>             )
mistral-vibe>
mistral-vibe>         assert isinstance(excinfo.value, BaseExceptionGroup)
mistral-vibe> >       assert unwrap_oauth_refresh_error(excinfo.value) is raised
mistral-vibe> E       assert None is MCPOAuthInvalidGrant("OAuth refresh failed for MCP server 'linear': invalid_grant. Run `/mcp login linear` to re-authenticate.")
mistral-vibe> E        +  where None = unwrap_oauth_refresh_error(ExceptionGroup('unhandled errors in a TaskGroup', [ValueError('not enough values to unpack (expected 3, got 2)')]))
mistral-vibe> E        +    where ExceptionGroup('unhandled errors in a TaskGroup', [ValueError('not enough values to unpack (expected 3, got 2)')]) = <ExceptionInfo ExceptionGroup('unhandled errors in a TaskGroup', [ValueError('not enough values to unpack (expected 3, got 2)')]) tblen=5>.value
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1096: AssertionError
mistral-vibe> _ TestPerformOAuthLogin.test_confidential_dcr_registration_authenticates_with_basic _
mistral-vibe> [gw2] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestPerformOAuthLogin object at 0x7fffdfc10050>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffe1ae3360>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_confidential_dcr_registration_authenticates_with_basic(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         # Supabase-style server: DCR accepts the public-client request but the
mistral-vibe>         # response issues a client_secret and omits token_endpoint_auth_method.
mistral-vibe>         # The exchange must authenticate with that secret, using HTTP Basic
mistral-vibe>         # because the server advertises it (RFC 7591 §2 default; RFC 6749
mistral-vibe>         # §2.3.1 makes Basic the method every AS must support).
mistral-vibe> >       exchange_request = await self._run_login_with_secret_issuing_server(
mistral-vibe>             memory_keyring,
mistral-vibe>             token_endpoint_auth_methods_supported=[
mistral-vibe>                 "client_secret_basic",
mistral-vibe>                 "client_secret_post",
mistral-vibe>             ],
mistral-vibe>         )
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1346:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1457: in _run_login_with_secret_issuing_server
mistral-vibe>     await perform_oauth_login(srv, on_url=on_url)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:676: in perform_oauth_login
mistral-vibe>     await _attempt_oauth_login(server, auth, on_url, declared)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:713: in _attempt_oauth_login
mistral-vibe>     await _request_oauth_login(server, provider, declared_headers)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:736: in _request_oauth_login
mistral-vibe>     async with VibeAsyncHTTPClient(
mistral-vibe> /build/source/vibe/utils/http.py:145: in __init__
mistral-vibe>     super().__init__(**kwargs)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1376: in __init__
mistral-vibe>     super().__init__(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:208: in __init__
mistral-vibe>     self._auth = self._build_auth(auth)
mistral-vibe>                  ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <vibe.utils.http.VibeAsyncHTTPClient object at 0x7fffeead7dd0>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe1ae3e10>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe1ae3e10>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestPerformOAuthLogin.test_a_server_that_refuses_get_is_still_challenged_into_oauth _
mistral-vibe> [gw5] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestPerformOAuthLogin object at 0x7fffe00bd650>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffdc17b250>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_a_server_that_refuses_get_is_still_challenged_into_oauth(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         # Prepare
mistral-vibe>         server_url = "https://mcp.example.com/mcp"
mistral-vibe>         srv = _oauth_server(name="demo", url=server_url, scopes=["read"])
mistral-vibe>         discovered = False
mistral-vibe>
mistral-vibe>         async def on_url(_url: str) -> None:
mistral-vibe>             pass
mistral-vibe>
mistral-vibe>         def _resource_metadata(_request: httpx.Request) -> httpx.Response:
mistral-vibe>             nonlocal discovered
mistral-vibe>             discovered = True
mistral-vibe>             raise httpx.ConnectError("stop here")
mistral-vibe>
mistral-vibe>         # Do
mistral-vibe>         async with respx.mock(assert_all_called=False) as router:
mistral-vibe>             get_route = router.get(server_url).mock(
mistral-vibe>                 return_value=httpx.Response(405, text="Method Not Allowed")
mistral-vibe>             )
mistral-vibe>             post_route = router.post(server_url).mock(
mistral-vibe>                 return_value=httpx.Response(
mistral-vibe>                     401,
mistral-vibe>                     headers={
mistral-vibe>                         "WWW-Authenticate": (
mistral-vibe>                             "Bearer resource_metadata="
mistral-vibe>                             '"https://mcp.example.com'
mistral-vibe>                             '/.well-known/oauth-protected-resource"'
mistral-vibe>                         )
mistral-vibe>                     },
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>             router.get(
mistral-vibe>                 "https://mcp.example.com/.well-known/oauth-protected-resource"
mistral-vibe>             ).mock(side_effect=_resource_metadata)
mistral-vibe>
mistral-vibe>             with pytest.raises(MCPOAuthLoginFailed):
mistral-vibe> >               await perform_oauth_login(srv, on_url=on_url)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1500:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:676: in perform_oauth_login
mistral-vibe>     await _attempt_oauth_login(server, auth, on_url, declared)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:713: in _attempt_oauth_login
mistral-vibe>     await _request_oauth_login(server, provider, declared_headers)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:736: in _request_oauth_login
mistral-vibe>     async with VibeAsyncHTTPClient(
mistral-vibe> /build/source/vibe/utils/http.py:145: in __init__
mistral-vibe>     super().__init__(**kwargs)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1376: in __init__
mistral-vibe>     super().__init__(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:208: in __init__
mistral-vibe>     self._auth = self._build_auth(auth)
mistral-vibe>                  ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <vibe.utils.http.VibeAsyncHTTPClient object at 0x7fffdc155310>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffdc154e90>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffdc154e90>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestPerformOAuthLogin.test_the_challenge_carries_the_headers_the_server_was_declared_with _
mistral-vibe> [gw0] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestPerformOAuthLogin object at 0x7fffdf8cad50>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffded901b0>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_the_challenge_carries_the_headers_the_server_was_declared_with(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         # Prepare
mistral-vibe>         server_url = "https://mcp.example.com/mcp"
mistral-vibe>         srv = _oauth_server(name="demo", url=server_url, scopes=["read"])
mistral-vibe>
mistral-vibe>         async def on_url(_url: str) -> None:
mistral-vibe>             pass
mistral-vibe>
mistral-vibe>         # Do
mistral-vibe>         async with respx.mock(assert_all_called=False) as router:
mistral-vibe>             post_route = router.post(server_url).mock(
mistral-vibe>                 side_effect=httpx.ConnectError(
mistral-vibe>                     "stop here", request=httpx.Request("POST", server_url)
mistral-vibe>                 )
mistral-vibe>             )
mistral-vibe>             with pytest.raises(MCPOAuthLoginFailed):
mistral-vibe> >               await perform_oauth_login(
mistral-vibe>                     srv,
mistral-vibe>                     on_url=on_url,
mistral-vibe>                     headers={"X-Figma-Plugin-Bundle": "figma_prod@2_2_96"},
mistral-vibe>                 )
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1552:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:676: in perform_oauth_login
mistral-vibe>     await _attempt_oauth_login(server, auth, on_url, declared)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:713: in _attempt_oauth_login
mistral-vibe>     await _request_oauth_login(server, provider, declared_headers)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:736: in _request_oauth_login
mistral-vibe>     async with VibeAsyncHTTPClient(
mistral-vibe> /build/source/vibe/utils/http.py:145: in __init__
mistral-vibe>     super().__init__(**kwargs)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1376: in __init__
mistral-vibe>     super().__init__(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:208: in __init__
mistral-vibe>     self._auth = self._build_auth(auth)
mistral-vibe>                  ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <vibe.utils.http.VibeAsyncHTTPClient object at 0x7fffdeb750d0>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe26d7ce0>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe26d7ce0>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestPerformOAuthLogin.test_confidential_dcr_registration_falls_back_to_secret_post _
mistral-vibe> [gw2] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestPerformOAuthLogin object at 0x7fffdfc10160>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffe3cca330>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_confidential_dcr_registration_falls_back_to_secret_post(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         # A server that only advertises client_secret_post still gets its
mistral-vibe>         # server-issued secret honored, just in the POST body.
mistral-vibe> >       exchange_request = await self._run_login_with_secret_issuing_server(
mistral-vibe>             memory_keyring, token_endpoint_auth_methods_supported=["client_secret_post"]
mistral-vibe>         )
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1369:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1457: in _run_login_with_secret_issuing_server
mistral-vibe>     await perform_oauth_login(srv, on_url=on_url)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:676: in perform_oauth_login
mistral-vibe>     await _attempt_oauth_login(server, auth, on_url, declared)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:713: in _attempt_oauth_login
mistral-vibe>     await _request_oauth_login(server, provider, declared_headers)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:736: in _request_oauth_login
mistral-vibe>     async with VibeAsyncHTTPClient(
mistral-vibe> /build/source/vibe/utils/http.py:145: in __init__
mistral-vibe>     super().__init__(**kwargs)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1376: in __init__
mistral-vibe>     super().__init__(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:208: in __init__
mistral-vibe>     self._auth = self._build_auth(auth)
mistral-vibe>                  ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <vibe.utils.http.VibeAsyncHTTPClient object at 0x7fffe2ab5e50>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe3cca450>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe3cca450>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
mistral-vibe> _ TestPerformOAuthLogin.test_probe_without_challenge_fails_instead_of_saving_fingerprint _
mistral-vibe> [gw2] linux -- Python 3.14.8 /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14
mistral-vibe>
mistral-vibe> self = <tests.core.auth.test_mcp_oauth.TestPerformOAuthLogin object at 0x7fffdfba0450>
mistral-vibe> memory_keyring = <tests.core.auth.test_mcp_oauth._MemoryKeyring object at 0x7fffe11babe0>
mistral-vibe>
mistral-vibe>     @pytest.mark.asyncio
mistral-vibe>     async def test_probe_without_challenge_fails_instead_of_saving_fingerprint(
mistral-vibe>         self, memory_keyring: _MemoryKeyring
mistral-vibe>     ) -> None:
mistral-vibe>         # A probe the server never challenges leaves no token: login must fail, not save a fingerprint (VIBE-4667).
mistral-vibe>         server_url = "https://mcp.example.com/mcp"
mistral-vibe>         srv = _oauth_server(name="demo", url=server_url, scopes=["read"])
mistral-vibe>
mistral-vibe>         async def on_url(_url: str) -> None:
mistral-vibe>             pass
mistral-vibe>
mistral-vibe>         async with respx.mock(assert_all_called=False) as router:
mistral-vibe>             post_route = router.post(server_url).mock(
mistral-vibe>                 return_value=httpx.Response(200, json={"ok": True})
mistral-vibe>             )
mistral-vibe>             with pytest.raises(MCPOAuthLoginFailed):
mistral-vibe> >               await perform_oauth_login(srv, on_url=on_url)
mistral-vibe>
mistral-vibe> /build/source/tests/core/auth/test_mcp_oauth.py:1527:
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:676: in perform_oauth_login
mistral-vibe>     await _attempt_oauth_login(server, auth, on_url, declared)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:713: in _attempt_oauth_login
mistral-vibe>     await _request_oauth_login(server, provider, declared_headers)
mistral-vibe> /build/source/vibe/core/auth/mcp_oauth.py:736: in _request_oauth_login
mistral-vibe>     async with VibeAsyncHTTPClient(
mistral-vibe> /build/source/vibe/utils/http.py:145: in __init__
mistral-vibe>     super().__init__(**kwargs)
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:1376: in __init__
mistral-vibe>     super().__init__(
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:208: in __init__
mistral-vibe>     self._auth = self._build_auth(auth)
mistral-vibe>                  ^^^^^^^^^^^^^^^^^^^^^^
mistral-vibe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
mistral-vibe>
mistral-vibe> self = <vibe.utils.http.VibeAsyncHTTPClient object at 0x7fffeead7c50>
mistral-vibe> auth = <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe25d6580>
mistral-vibe>
mistral-vibe>     def _build_auth(self, auth: AuthTypes | None) -> Auth | None:
mistral-vibe>         if auth is None:
mistral-vibe>             return None
mistral-vibe>         elif isinstance(auth, tuple):
mistral-vibe>             return BasicAuth(username=auth[0], password=auth[1])
mistral-vibe>         elif isinstance(auth, Auth):
mistral-vibe>             return auth
mistral-vibe>         elif callable(auth):
mistral-vibe>             return FunctionAuth(func=auth)
mistral-vibe>         else:
mistral-vibe> >           raise TypeError(f'Invalid "auth" argument: {auth!r}')
mistral-vibe> E           TypeError: Invalid "auth" argument: <vibe.core.auth._mcp_oauth_provider.RefreshAwareOAuthClientProvider object at 0x7fffe25d6580>
mistral-vibe>
mistral-vibe> /nix/store/2pd31ca0pr4kbd7iilxshv8m3zhzbxqk-python3.14-httpx-0.28.1/lib/python3.14/site-packages/httpx/_client.py:455: TypeError
```
[mistral-vibe-3.0.1.log](https://github.com/user-attachments/files/33932375/mistral-vibe-3.0.1.log)

`flake.nix` contains:
```nix
      nixpkgs.overlays = [
        (final: prev: {
          unstable = import inputs.nixpkgs-unstable {
            inherit (final) config;
            system = prev.stdenv.hostPlatform.system;
          };
        })
      ];
```
`home-configuration.nix` contains:
```nix
    programs.mistral-vibe = {
      enable = true;
      package = pkgs.unstable.mistral-vibe;
    };
    programs.zed-editor = {
      enable = true;
      userSettings = {
        agent_servers = {
          "Mistral Vibe" = {
            type = "custom";
            command = lib.getExe' pkgs.unstable.mistral-vibe "vibe-acp";
            args = [ ];
            env = { };
          };
        };
      };
    };
```
/cc @GaetanLepage
