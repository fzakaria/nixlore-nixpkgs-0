From: "monk3yd" <monk3yd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Sun, 19 Oct 2025 18:16:02 +0000
Message-ID: <451542.rc2443427540@nixpkgs.nixlore.dev>
In-Reply-To: <451542.rc2443405101@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.rc2443405101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2443427540
X-GitHub-Login: monk3yd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pythonImportsCheck = [ "impit" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Disable tests that fail in the sandboxed build environment.
> +  # - basic_client_test.py: Fails with "impit.ConnectError: Failed to connect to the server" due to network restrictions.
> +  # - async_client_test.py & response_test.py: Fail with "Failed: async def functions are not natively supported".

That effectively removes the async error! Still getting though:
```
=========================== short test summary info ============================
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_basic_requests[http://-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_basic_requests[http://-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_basic_requests[http://-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_basic_requests[https://-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_basic_requests[https://-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_basic_requests[https://-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_context_manager[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_context_manager[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_context_manager[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_boringssl_based_server[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_boringssl_based_server[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_boringssl_based_server[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_headers_work[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_headers_work[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_headers_work[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_client_wide_headers_work[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_client_wide_headers_work[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_client_wide_headers_work[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_request_headers_over_client_headers[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_request_headers_over_client_headers[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_request_headers_over_client_headers[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookies_nonstandard[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookies_nonstandard[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookies_nonstandard[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_complex_cookies[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_complex_cookies[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_complex_cookies[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookie_jar_works[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookie_jar_works[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookie_jar_works[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookies_param_works[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookies_param_works[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_cookies_param_works[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_overwriting_headers_work[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_overwriting_headers_work[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_overwriting_headers_work[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[GET-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[GET-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[GET-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[POST-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[POST-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[POST-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[PUT-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[PUT-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[PUT-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[DELETE-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[DELETE-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[DELETE-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[PATCH-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[PATCH-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[PATCH-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[HEAD-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[HEAD-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[HEAD-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[OPTIONS-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[OPTIONS-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_methods_work[OPTIONS-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_default_no_redirect[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_default_no_redirect[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_default_no_redirect[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_follow_redirects[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_follow_redirects[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_follow_redirects[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_limit_redirects[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_limit_redirects[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_limit_redirects[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_local_address[addresses1-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_local_address[addresses1-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestBasicRequests::test_local_address[addresses1-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_string_body[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_string_body[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_string_body[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_string_body_in_data[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_string_body_in_data[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_string_body_in_data[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_form_non_ascii[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_form_non_ascii[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_form_non_ascii[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_binary_body[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_binary_body[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_passing_binary_body[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[POST-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[POST-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[POST-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[PUT-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[PUT-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[PUT-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[PATCH-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[PATCH-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_methods_accept_request_body[PATCH-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_content[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_content[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestRequestBody::test_content[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_read[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_read[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_read[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_iter_bytes[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_iter_bytes[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_iter_bytes[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_response_with_context_manager[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_response_with_context_manager[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_response_with_context_manager[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_read_after_close[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_read_after_close[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_read_after_close[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_two_read_calls[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_two_read_calls[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_two_read_calls[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_two_iter_bytes_calls[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_two_iter_bytes_calls[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_two_iter_bytes_calls[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_iter_bytes_without_consumed[chrome] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_iter_bytes_without_consumed[firefox] - Failed: async def functions are not natively supported.
FAILED impit-python/test/async_client_test.py::TestStreamRequest::test_iter_bytes_without_consumed[None] - Failed: async def functions are not natively supported.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_basic_requests[http://-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_basic_requests[http://-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_basic_requests[http://-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_basic_requests[https://-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_basic_requests[https://-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_basic_requests[https://-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_context_manager[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_context_manager[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_context_manager[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_boringssl_based_server[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_boringssl_based_server[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_boringssl_based_server[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_content_encoding[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_content_encoding[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_content_encoding[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_headers_work[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_headers_work[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_headers_work[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_client_wide_headers_work[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_client_wide_headers_work[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_client_wide_headers_work[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_request_headers_over_client_headers[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_request_headers_over_client_headers[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_request_headers_over_client_headers[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookies_nonstandard[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookies_nonstandard[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookies_nonstandard[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_complex_cookies[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_complex_cookies[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_complex_cookies[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookie_jar_works[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookie_jar_works[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookie_jar_works[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookies_param_works[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookies_param_works[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_cookies_param_works[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_overwriting_headers_work[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_overwriting_headers_work[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_overwriting_headers_work[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[GET-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[GET-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[GET-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[POST-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[POST-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[POST-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[PUT-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[PUT-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[PUT-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[DELETE-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[DELETE-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[DELETE-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[PATCH-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[PATCH-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[PATCH-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[HEAD-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[HEAD-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[HEAD-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[OPTIONS-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[OPTIONS-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_methods_work[OPTIONS-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_default_no_redirect[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_default_no_redirect[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_default_no_redirect[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_follow_redirects[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_follow_redirects[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_follow_redirects[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_limit_redirects[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_limit_redirects[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_limit_redirects[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_local_address[addresses1-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_local_address[addresses1-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestBasicRequests::test_local_address[addresses1-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_string_body[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_string_body[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_string_body[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_string_body_in_data[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_string_body_in_data[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_string_body_in_data[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_form_non_ascii[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_form_non_ascii[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_form_non_ascii[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_binary_body[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_binary_body[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_passing_binary_body[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[POST-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[POST-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[POST-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[PUT-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[PUT-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[PUT-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[PATCH-chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[PATCH-firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_methods_accept_request_body[PATCH-None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_content[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_content[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestRequestBody::test_content[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_read[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_read[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_read[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_iter_bytes[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_iter_bytes[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_iter_bytes[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_response_with_context_manager[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_response_with_context_manager[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_response_with_context_manager[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_read_after_close[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_read_after_close[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_read_after_close[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_two_read_calls[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_two_read_calls[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_two_read_calls[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_two_iter_bytes_calls[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_two_iter_bytes_calls[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_two_iter_bytes_calls[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_iter_bytes_without_consumed[chrome] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_iter_bytes_without_consumed[firefox] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/basic_client_test.py::TestStreamRequest::test_iter_bytes_without_consumed[None] - impit.ConnectError: Failed to connect to the server.
FAILED impit-python/test/response_test.py::test_setattr - Failed: async def functions are not natively supported.
```
