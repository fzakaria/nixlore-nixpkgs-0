From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-multipart: 0.0.22 -> 0.0.29
Date: Wed, 22 Apr 2026 22:12:10 +0000
Message-ID: <512553.c4300282509@nixpkgs.nixlore.dev>
In-Reply-To: <512553@nixpkgs.nixlore.dev>
References: <512553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512553#issuecomment-4300282509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `python3Packages.asgi-csrf`.

Test logs
```
============================= test session starts ==============================
platform linux -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: anyio-4.13.0, asyncio-1.3.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collected 48 items                                                             

tests/test_asgi_csrf.py ............FFFFFFF............................. [100%]

=================================== FAILURES ===================================
________________________________ test_multipart ________________________________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY'

    @pytest.mark.asyncio
    async def test_multipart(csrftoken):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(hello_world_app, signing_secret=SECRET)
            ),
            cookies={"csrftoken": csrftoken},
        ) as client:
>           response = await client.post(
                "http://localhost/",
                data={"csrftoken": csrftoken},
                files={"csv": ("data.csv", "blah,foo\n1,2", "text/csv")},
            )

tests/test_asgi_csrf.py:238: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1859: in post
    return await self.request(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1540: in request
    return await self.send(request, auth=auth, follow_redirects=follow_redirects)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'59ce1bcd6e5bce1498a3890acd3c29f4'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff5973ec0>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
__________________ test_multipart_failure_wrong_token[False] ___________________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY', custom_errors = False

    @pytest.mark.asyncio
    @pytest.mark.parametrize("custom_errors", (False, True))
    async def test_multipart_failure_wrong_token(csrftoken, custom_errors):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(
                    hello_world_app,
                    signing_secret=SECRET,
                    send_csrf_failed=custom_csrf_failed if custom_errors else None,
                )
            ),
            cookies={"csrftoken": csrftoken[:-1]},
        ) as client:
>           response = await client.post(
                "http://localhost/",
                data={"csrftoken": csrftoken},
                files={"csv": ("data.csv", "blah,foo\n1,2", "text/csv")},
            )

tests/test_asgi_csrf.py:260: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1859: in post
    return await self.request(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1540: in request
    return await self.send(request, auth=auth, follow_redirects=follow_redirects)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'707efa99b4f120dcbd40da5421ecade1'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff59732e0>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
___________________ test_multipart_failure_wrong_token[True] ___________________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY', custom_errors = True

    @pytest.mark.asyncio
    @pytest.mark.parametrize("custom_errors", (False, True))
    async def test_multipart_failure_wrong_token(csrftoken, custom_errors):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(
                    hello_world_app,
                    signing_secret=SECRET,
                    send_csrf_failed=custom_csrf_failed if custom_errors else None,
                )
            ),
            cookies={"csrftoken": csrftoken[:-1]},
        ) as client:
>           response = await client.post(
                "http://localhost/",
                data={"csrftoken": csrftoken},
                files={"csv": ("data.csv", "blah,foo\n1,2", "text/csv")},
            )

tests/test_asgi_csrf.py:260: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1859: in post
    return await self.request(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1540: in request
    return await self.send(request, auth=auth, follow_redirects=follow_redirects)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'81519e6d6312fb6cdac0943082f9c5c8'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff5488540>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
_________________ test_multipart_failure_missing_token[False] __________________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY', custom_errors = False

    @pytest.mark.asyncio
    @pytest.mark.parametrize("custom_errors", (False, True))
    async def test_multipart_failure_missing_token(csrftoken, custom_errors):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(
                    hello_world_app,
                    signing_secret=SECRET,
                    send_csrf_failed=custom_csrf_failed if custom_errors else None,
                )
            ),
            cookies={"csrftoken": csrftoken},
        ) as client:
>           response = await client.post(
                "http://localhost/",
                data={"foo": "bar"},
                files=TrickEmptyDictionary(),
            )

tests/test_asgi_csrf.py:292: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1859: in post
    return await self.request(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1540: in request
    return await self.send(request, auth=auth, follow_redirects=follow_redirects)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'47446645532da4e40c5d8ad1c56e027f'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff54ae480>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
__________________ test_multipart_failure_missing_token[True] __________________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY', custom_errors = True

    @pytest.mark.asyncio
    @pytest.mark.parametrize("custom_errors", (False, True))
    async def test_multipart_failure_missing_token(csrftoken, custom_errors):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(
                    hello_world_app,
                    signing_secret=SECRET,
                    send_csrf_failed=custom_csrf_failed if custom_errors else None,
                )
            ),
            cookies={"csrftoken": csrftoken},
        ) as client:
>           response = await client.post(
                "http://localhost/",
                data={"foo": "bar"},
                files=TrickEmptyDictionary(),
            )

tests/test_asgi_csrf.py:292: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1859: in post
    return await self.request(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1540: in request
    return await self.send(request, auth=auth, follow_redirects=follow_redirects)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'3158bc0562713b0dcdee04fdf8899f18'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff54af1a0>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
____________ test_multipart_failure_file_comes_before_token[False] _____________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY', custom_errors = False

    @pytest.mark.asyncio
    @pytest.mark.parametrize("custom_errors", (False, True))
    async def test_multipart_failure_file_comes_before_token(csrftoken, custom_errors):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(
                    hello_world_app,
                    signing_secret=SECRET,
                    send_csrf_failed=custom_csrf_failed if custom_errors else None,
                )
            )
        ) as client:
            request = httpx.Request(
                url="http://localhost/",
                method="POST",
                content=(
                    b"--boo\r\n"
                    b'Content-Disposition: form-data; name="csv"; filename="data.csv"'
                    b"\r\nContent-Type: text/csv\r\n\r\n"
                    b"blah,foo\n1,2"
                    b"\r\n"
                    b"--boo\r\n"
                    b'Content-Disposition: form-data; name="csrftoken"\r\n\r\n'
                    + csrftoken.encode("utf-8")
                    + b"\r\n"
                    b"--boo--\r\n"
                ),
                headers={"content-type": "multipart/form-data; boundary=boo"},
                cookies={"csrftoken": csrftoken},
            )
>           response = await client.send(request)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_asgi_csrf.py:335: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'boo'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff5298400>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
_____________ test_multipart_failure_file_comes_before_token[True] _____________

csrftoken = 'InRva2VuIg.49BUIh1HVBjcyCpg_4018iFDFdY', custom_errors = True

    @pytest.mark.asyncio
    @pytest.mark.parametrize("custom_errors", (False, True))
    async def test_multipart_failure_file_comes_before_token(csrftoken, custom_errors):
        async with httpx.AsyncClient(
            transport=httpx.ASGITransport(
                app=asgi_csrf(
                    hello_world_app,
                    signing_secret=SECRET,
                    send_csrf_failed=custom_csrf_failed if custom_errors else None,
                )
            )
        ) as client:
            request = httpx.Request(
                url="http://localhost/",
                method="POST",
                content=(
                    b"--boo\r\n"
                    b'Content-Disposition: form-data; name="csv"; filename="data.csv"'
                    b"\r\nContent-Type: text/csv\r\n\r\n"
                    b"blah,foo\n1,2"
                    b"\r\n"
                    b"--boo\r\n"
                    b'Content-Disposition: form-data; name="csrftoken"\r\n\r\n'
                    + csrftoken.encode("utf-8")
                    + b"\r\n"
                    b"--boo--\r\n"
                ),
                headers={"content-type": "multipart/form-data; boundary=boo"},
                cookies={"csrftoken": csrftoken},
            )
>           response = await client.send(request)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^

tests/test_asgi_csrf.py:335: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1629: in send
    response = await self._send_handling_auth(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1657: in _send_handling_auth
    response = await self._send_handling_redirects(
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1694: in _send_handling_redirects
    response = await self._send_single_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_client.py:1730: in _send_single_request
    response = await transport.handle_async_request(request)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/r70kacvi02lxf71qmdhqqfjfbbzcr2pc-python3.13-httpx-0.28.1/lib/python3.13/site-packages/httpx/_transports/asgi.py:170: in handle_async_request
    await self.app(scope, receive, send)
asgi_csrf.py:198: in app_wrapped_with_csrf
    ) = await _parse_multipart_form_data(boundary, receive)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

boundary = b'boo'
receive = <function ASGITransport.handle_async_request.<locals>.receive at 0x7ffff54aefc0>

    async def _parse_multipart_form_data(boundary, receive):
        # Returns (csrftoken, replay_receive) - or raises an exception
        csrftoken = None
    
        def on_field(field):
            if field.field_name == b"csrftoken":
                csrftoken = field.value.decode("utf-8")
                raise TokenFound(csrftoken)
    
        class ErrorOnWrite:
            def __init__(self, file_name, field_name, config):
                pass
    
            def write(self, data):
                raise FileBeforeToken
    
        body = b""
        more_body = True
        messages = []
    
        async def replay_receive():
            if messages:
                return messages.pop(0)
            else:
                return await receive()
    
>       form_parser = FormParser(
            "multipart/form-data",
            on_field,
            lambda: None,
            boundary=boundary,
            FileClass=ErrorOnWrite,
        )
E       TypeError: FormParser.__init__() got an unexpected keyword argument 'FileClass'

asgi_csrf.py:291: TypeError
=========================== short test summary info ============================
FAILED tests/test_asgi_csrf.py::test_multipart - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
FAILED tests/test_asgi_csrf.py::test_multipart_failure_wrong_token[False] - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
FAILED tests/test_asgi_csrf.py::test_multipart_failure_wrong_token[True] - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
FAILED tests/test_asgi_csrf.py::test_multipart_failure_missing_token[False] - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
FAILED tests/test_asgi_csrf.py::test_multipart_failure_missing_token[True] - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
FAILED tests/test_asgi_csrf.py::test_multipart_failure_file_comes_before_token[False] - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
FAILED tests/test_asgi_csrf.py::test_multipart_failure_file_comes_before_token[True] - TypeError: FormParser.__init__() got an unexpected keyword argument 'FileCl...
========================= 7 failed, 41 passed in 0.70s =========================
```
cc @risicle
c.f. https://github.com/simonw/asgi-csrf/issues/38
