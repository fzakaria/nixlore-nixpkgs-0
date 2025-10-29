From: "VictorEngmarkHexagon" <VictorEngmarkHexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elastic-transport: Flaky test_sniff_before_requests, test_sniff_on_node_failure
Date: Wed, 29 Oct 2025 07:26:21 +0000
Message-ID: <456677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456677
X-GitHub-Login: VictorEngmarkHexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I observed both of these failing once in the same build on nixbuild.net.

Caveat: This was run in a heavily customised Nix environment (closed source), so it's possible that it's only reproducible within this environment. Feel free to close if that's too unlikely to be relevant for the regular build.

### Steps to reproduce

`nix build .#.legacyPackages.x86_64-linux.python3Packages.elastic-transport`

### Expected behaviour

No test failures

### Screenshots

_No response_

### Relevant log output
```console
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(fingerprint\)\ and\ not\ \(ssl\)\ and\ not\ \(test_custom_headers\)\ and\ not\ \(test_custom_user_agent\)\ and\ not\ \(test_default_headers\)\ and\ not\ \(test_head\)\ and\ not\ \(tls\)\ and\ not\ \(test_simple_request\)\ and\ not\ \(test_node\)\ and\ not\ \(test_debug_logging\)\ and\ not\ \(test_debug_logging_uncompressed_body\)\ and\ not\ \(test_debug_logging_no_body\)\ and\ not\ \(test_httpbin\)\ and\ not\ \(test_sniffed_nodes_added_to_pool\)\ and\ not\ \(test_async_transport_httpbin\) -W ignore::DeprecationWarning
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.5.0 -- /nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/bin/python3.12
cachedir: .pytest_cache
rootdir: /build/source
configfile: setup.cfg
plugins: asyncio-0.26.0, pytest_httpserver-1.1.2, respx-0.22.0, anyio-4.9.0
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope="function", asyncio_default_test_loop_scope=function
collected 462 items / 179 deselected / 283 selected                            

tests/async_/test_async_transport.py::test_transport_close_node_pool PASSED [  0%]
tests/async_/test_async_transport.py::test_request_with_custom_user_agent_header PASSED [  0%]
tests/async_/test_async_transport.py::test_body_gets_encoded_into_bytes PASSED [  1%]
tests/async_/test_async_transport.py::test_body_bytes_get_passed_untouched PASSED [  1%]
tests/async_/test_async_transport.py::test_kwargs_passed_on_to_node_pool PASSED [  1%]
tests/async_/test_async_transport.py::test_request_will_fail_after_x_retries PASSED [  2%]
tests/async_/test_async_transport.py::test_retry_on_timeout[True] PASSED [  2%]
tests/async_/test_async_transport.py::test_retry_on_timeout[False] PASSED [  2%]
tests/async_/test_async_transport.py::test_retry_on_status PASSED        [  3%]
tests/async_/test_async_transport.py::test_failed_connection_will_be_marked_as_dead PASSED [  3%]
tests/async_/test_async_transport.py::test_resurrected_connection_will_be_marked_as_live_on_success PASSED [  3%]
tests/async_/test_async_transport.py::test_mark_dead_error_doesnt_raise PASSED [  4%]
tests/async_/test_async_transport.py::test_transport_client_meta_node_class[aiohttp-ai] PASSED [  4%]
tests/async_/test_async_transport.py::test_transport_client_meta_node_class[AiohttpHttpNode-ai] PASSED [  4%]
tests/async_/test_async_transport.py::test_transport_client_meta_node_class[httpxasync-hx] PASSED [  5%]
tests/async_/test_async_transport.py::test_transport_client_meta_node_class[HttpxAsyncHttpNode-hx] PASSED [  5%]
tests/async_/test_async_transport.py::test_transport_default_client_meta_node_class PASSED [  6%]
tests/async_/test_async_transport.py::test_transport_and_node_are_async[urllib3] PASSED [  6%]
tests/async_/test_async_transport.py::test_transport_and_node_are_async[requests] PASSED [  6%]
tests/async_/test_async_transport.py::test_transport_and_node_are_async[Urllib3HttpNode] PASSED [  7%]
tests/async_/test_async_transport.py::test_transport_and_node_are_async[RequestsHttpNode] PASSED [  7%]
tests/async_/test_async_transport.py::test_sniff_on_start PASSED         [  7%]
tests/async_/test_async_transport.py::test_sniff_before_requests FAILED  [  8%]
tests/async_/test_async_transport.py::test_sniff_on_node_failure FAILED  [  8%]
tests/async_/test_async_transport.py::test_error_with_sniffing_enabled_without_callback[kwargs0] PASSED [  8%]
tests/async_/test_async_transport.py::test_error_with_sniffing_enabled_without_callback[kwargs1] PASSED [  9%]
tests/async_/test_async_transport.py::test_error_with_sniffing_enabled_without_callback[kwargs2] PASSED [  9%]
tests/async_/test_async_transport.py::test_error_sniffing_callback_without_sniffing_enabled PASSED [  9%]
tests/async_/test_async_transport.py::test_heterogeneous_node_config_warning_with_sniffing PASSED [ 10%]
tests/async_/test_async_transport.py::test_sniff_error_resets_lock_and_last_sniffed_at PASSED [ 10%]
tests/async_/test_async_transport.py::test_sniff_on_start_no_results_errors[<lambda>] PASSED [ 10%]
tests/async_/test_async_transport.py::test_sniff_on_start_no_results_errors[_empty_sniff] PASSED [ 11%]
tests/async_/test_async_transport.py::test_multiple_tasks_test[1] PASSED [ 11%]
tests/async_/test_async_transport.py::test_multiple_tasks_test[8] PASSED [ 12%]
tests/node/test_base.py::test_unknown_parameter[Urllib3HttpNode] PASSED  [ 12%]
tests/node/test_base.py::test_unknown_parameter[RequestsHttpNode] PASSED [ 12%]
tests/node/test_base.py::test_unknown_parameter[AiohttpHttpNode] PASSED  [ 13%]
tests/node/test_base.py::test_unknown_parameter[HttpxAsyncHttpNode] PASSED [ 13%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options PASSED [ 13%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options_timeout[options0] PASSED [ 14%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options_timeout[options1] PASSED [ 14%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options_timeout[options2] PASSED [ 14%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options_timeout[options3] PASSED [ 15%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options_timeout[options4] PASSED [ 15%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_aiohttp_options_timeout[options5] PASSED [ 15%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_http_compression PASSED [ 16%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_no_http_compression[None] PASSED [ 16%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_no_http_compression[False] PASSED [ 16%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_uses_https_if_verify_certs_is_off[url] PASSED [ 17%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_uses_https_if_verify_certs_is_off[/url] PASSED [ 17%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_uses_https_if_verify_certs_is_off_no_show_warning PASSED [ 18%]
tests/node/test_http_aiohttp.py::TestAiohttpHttpNode::test_merge_headers PASSED [ 18%]
tests/node/test_http_aiohttp.py::test_repr PASSED                        [ 18%]
tests/node/test_http_httpx.py::TestHttpxAsyncNodeCreation::test_uses_https_if_verify_certs_is_off PASSED [ 19%]
tests/node/test_http_httpx.py::TestHttpxAsyncNodeCreation::test_no_warn_when_uses_https_if_verify_certs_is_off PASSED [ 19%]
tests/node/test_http_httpx.py::TestHttpxAsyncNode::test_compression PASSED [ 19%]
tests/node/test_http_httpx.py::TestHttpxAsyncNode::test_default_timeout PASSED [ 20%]
tests/node/test_http_httpx.py::TestHttpxAsyncNode::test_overwritten_timeout PASSED [ 20%]
tests/node/test_http_httpx.py::TestHttpxAsyncNode::test_merge_headers PASSED [ 20%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_close_session PASSED [ 21%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_merge_headers PASSED [ 21%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_no_http_compression PASSED [ 21%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_http_compression[None] PASSED [ 22%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_http_compression[] PASSED [ 22%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_timeout_override_default[None] PASSED [ 22%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_timeout_override_default[15] PASSED [ 23%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_uses_https_if_verify_certs_is_off PASSED [ 23%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_no_warn_when_uses_https_if_verify_certs_is_off PASSED [ 24%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_client_cert_is_used_as_session_cert PASSED [ 24%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_ca_certs_is_used_as_session_verify PASSED [ 24%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_surrogatepass_into_bytes PASSED [ 25%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_requests_no_session_auth[None] PASSED [ 25%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_requests_no_session_auth[_extras1] PASSED [ 25%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_requests_no_session_auth[_extras2] PASSED [ 26%]
tests/node/test_http_requests.py::TestRequestsHttpNode::test_requests_custom_auth PASSED [ 26%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_close_pool PASSED [ 26%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_no_http_compression PASSED [ 27%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_path_prefix_applied_to_target[/_search-/prefix/_search] PASSED [ 27%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_path_prefix_applied_to_target[/?key=val-/prefix/?key=val] PASSED [ 27%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_path_prefix_applied_to_target[/_search?key=val/-/prefix/_search?key=val/] PASSED [ 28%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_http_compression[None] PASSED [ 28%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_http_compression[] PASSED [ 28%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_timeout_override_default[None] PASSED [ 29%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_timeout_override_default[15] PASSED [ 29%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_uses_https_if_verify_certs_is_off PASSED [ 30%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_no_warn_when_uses_https_if_verify_certs_is_off PASSED [ 30%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_surrogatepass_into_bytes PASSED [ 30%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_uncompressed_body_logged XFAIL [ 31%]
tests/node/test_http_urllib3.py::TestUrllib3HttpNode::test_failed_request_logs XFAIL [ 31%]
tests/test_client_utils.py::test_create_user_agent PASSED                [ 31%]
tests/test_client_utils.py::test_client_meta_version[7.10.0-7.10.0] PASSED [ 32%]
tests/test_client_utils.py::test_client_meta_version[7.10.0-alpha1-7.10.0p] PASSED [ 32%]
tests/test_client_utils.py::test_client_meta_version[3.9.0b1-3.9.0p] PASSED [ 32%]
tests/test_client_utils.py::test_client_meta_version[3.9.pre1-3.9p] PASSED [ 33%]
tests/test_client_utils.py::test_client_meta_version[3.7.4.post1-3.7.4] PASSED [ 33%]
tests/test_client_utils.py::test_client_meta_version[3.7.4.post-3.7.4] PASSED [ 33%]
tests/test_client_utils.py::test_parse_cloud_id PASSED                   [ 34%]
tests/test_client_utils.py::test_parse_cloud_id_ports[:dXMtZWFzdC0xLmF3cy5mb3VuZC5pbzo5MjQzJDRmYTg4MjFlNzU2MzQwMzJiZWQxY2YyMjExMGUyZjk3JDRmYTg4MjFlNzU2MzQwMzJiZWQxY2YyMjExMGUyZjk2-9243] PASSED [ 34%]
tests/test_client_utils.py::test_parse_cloud_id_ports[:dXMtZWFzdC0xLmF3cy5mb3VuZC5pbzo0NDMkNGZhODgyMWU3NTYzNDAzMmJlZDFjZjIyMTEwZTJmOTckNGZhODgyMWU3NTYzNDAzMmJlZDFjZjIyMTEwZTJmOTY=-443] PASSED [ 34%]
tests/test_client_utils.py::test_parse_cloud_id_no_kibana[cluster:dXMtZWFzdC0xLmF3cy5mb3VuZC5pbyQ0ZmE4ODIxZTc1NjM0MDMyYmVkMWNmMjIxMTBlMmY5NyQ=] PASSED [ 35%]
tests/test_client_utils.py::test_parse_cloud_id_no_kibana[cluster:dXMtZWFzdC0xLmF3cy5mb3VuZC5pbyQ0ZmE4ODIxZTc1NjM0MDMyYmVkMWNmMjIxMTBlMmY5Nw==] PASSED [ 35%]
tests/test_client_utils.py::test_parse_cloud_id_no_es[cluster:dXMtZWFzdC0xLmF3cy5mb3VuZC5pbzo0NDMkJA==] PASSED [ 36%]
tests/test_client_utils.py::test_parse_cloud_id_no_es[cluster:dXMtZWFzdC0xLmF3cy5mb3VuZC5pbzo0NDM=] PASSED [ 36%]
tests/test_client_utils.py::test_invalid_cloud_id[cluster:] PASSED       [ 36%]
tests/test_client_utils.py::test_invalid_cloud_id[dXMtZWFzdC0xLmF3cy5mb3VuZC5pbyQ0ZmE4ODIxZTc1NjM0MDMyYmVkMWNmMjIxMTBlMmY5NyQ=] PASSED [ 37%]
tests/test_client_utils.py::test_invalid_cloud_id[cluster:\u0101] PASSED [ 37%]
tests/test_client_utils.py::test_url_to_node_config[https://localhost-https://localhost:443-] PASSED [ 37%]
tests/test_client_utils.py::test_url_to_node_config[http://localhost:3002-http://localhost:3002-] PASSED [ 38%]
tests/test_client_utils.py::test_url_to_node_config[http://127.0.0.1:3002-http://127.0.0.1:3002-] PASSED [ 38%]
tests/test_client_utils.py::test_url_to_node_config[http://127.0.0.1:3002/-http://127.0.0.1:3002-] PASSED [ 38%]
tests/test_client_utils.py::test_url_to_node_config[http://127.0.0.1:3002/path-prefix-http://127.0.0.1:3002/path-prefix-/path-prefix] PASSED [ 39%]
tests/test_client_utils.py::test_url_to_node_config[http://localhost:3002/url-prefix/-http://localhost:3002/url-prefix-/url-prefix] PASSED [ 39%]
tests/test_client_utils.py::test_url_to_node_config[https://localhost/url-prefix-https://localhost:443/url-prefix-/url-prefix] PASSED [ 39%]
tests/test_client_utils.py::test_url_to_node_config[http://[::1]:3002/url-prefix-http://[::1]:3002/url-prefix-/url-prefix] PASSED [ 40%]
tests/test_client_utils.py::test_url_to_node_config[https://[::1]:0/-https://[::1]:0-] PASSED [ 40%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[localhost:0] PASSED [ 40%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[[::1]:3002/url-prefix] PASSED [ 41%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[localhost] PASSED [ 41%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[localhost/] PASSED [ 42%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[localhost:3] PASSED [ 42%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[[::1]/url-prefix/] PASSED [ 42%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[[::1]] PASSED [ 43%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[[::1]:3002] PASSED [ 43%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[http://localhost] PASSED [ 43%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[localhost/url-prefix/] PASSED [ 44%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[localhost:3002/url-prefix] PASSED [ 44%]
tests/test_client_utils.py::test_url_to_node_config_error_missing_component[http://localhost/url-prefix] PASSED [ 44%]
tests/test_client_utils.py::test_url_to_node_config_use_default_ports_for_scheme[http://127.0.0.1-80] PASSED [ 45%]
tests/test_client_utils.py::test_url_to_node_config_use_default_ports_for_scheme[http://[::1]-80] PASSED [ 45%]
tests/test_client_utils.py::test_url_to_node_config_use_default_ports_for_scheme[HTTPS://localhost-443] PASSED [ 45%]
tests/test_client_utils.py::test_url_to_node_config_use_default_ports_for_scheme[https://localhost/url-prefix-443] PASSED [ 46%]
tests/test_client_utils.py::test_url_with_auth_into_authorization PASSED [ 46%]
tests/test_client_utils.py::test_basic_auth_errors[0] PASSED             [ 46%]
tests/test_client_utils.py::test_basic_auth_errors[1] PASSED             [ 47%]
tests/test_client_utils.py::test_basic_auth_errors[basic_auth2] PASSED   [ 47%]
tests/test_client_utils.py::test_basic_auth_errors[basic_auth3] PASSED   [ 48%]
tests/test_client_utils.py::test_basic_auth_errors[basic_auth4] PASSED   [ 48%]
tests/test_client_utils.py::test_basic_auth_errors[basic_auth5] PASSED   [ 48%]
tests/test_client_utils.py::test_basic_auth_errors[False] PASSED         [ 49%]
tests/test_client_utils.py::test_basic_auth_errors[basic_auth7] PASSED   [ 49%]
tests/test_exceptions.py::test_exception_repr_and_str PASSED             [ 49%]
tests/test_exceptions.py::test_api_error_status_repr PASSED              [ 50%]
tests/test_exceptions.py::test_api_error_is_not_transport_error PASSED   [ 50%]
tests/test_exceptions.py::test_transport_error_is_not_api_error PASSED   [ 50%]
tests/test_models.py::test_empty_node_config PASSED                      [ 51%]
tests/test_otel.py::test_no_span PASSED                                  [ 51%]
tests/test_otel.py::test_detailed_span PASSED                            [ 51%]
tests/test_otel.py::test_db_statement PASSED                             [ 52%]
tests/test_package.py::test__all__sorted[elastic_transport] PASSED       [ 52%]
tests/test_package.py::test__all__sorted[elastic_transport.client_utils] PASSED [ 53%]
tests/test_package.py::test__all__is_importable[elastic_transport] PASSED [ 53%]
tests/test_package.py::test__all__is_importable[elastic_transport.client_utils] PASSED [ 53%]
tests/test_package.py::test_module_rewritten PASSED                      [ 54%]
tests/test_response.py::test_response_meta[TextApiResponse] PASSED       [ 54%]
tests/test_response.py::test_response_meta[BinaryApiResponse] PASSED     [ 54%]
tests/test_response.py::test_response_meta[ObjectApiResponse] PASSED     [ 55%]
tests/test_response.py::test_response_meta[ListApiResponse] PASSED       [ 55%]
tests/test_response.py::test_text_response PASSED                        [ 55%]
tests/test_response.py::test_binary_response PASSED                      [ 56%]
tests/test_response.py::test_list_response PASSED                        [ 56%]
tests/test_response.py::test_list_object_response PASSED                 [ 56%]
tests/test_response.py::test_constructor_type_errors[args0-kwargs0-ObjectApiResponse] PASSED [ 57%]
tests/test_response.py::test_constructor_type_errors[args0-kwargs0-ListApiResponse] PASSED [ 57%]
tests/test_response.py::test_constructor_type_errors[args0-kwargs0-TextApiResponse] PASSED [ 57%]
tests/test_response.py::test_constructor_type_errors[args0-kwargs0-BinaryApiResponse] PASSED [ 58%]
tests/test_response.py::test_constructor_type_errors[args1-kwargs1-ObjectApiResponse] PASSED [ 58%]
tests/test_response.py::test_constructor_type_errors[args1-kwargs1-ListApiResponse] PASSED [ 59%]
tests/test_response.py::test_constructor_type_errors[args1-kwargs1-TextApiResponse] PASSED [ 59%]
tests/test_response.py::test_constructor_type_errors[args1-kwargs1-BinaryApiResponse] PASSED [ 59%]
tests/test_response.py::test_constructor_type_errors[args2-kwargs2-ObjectApiResponse] PASSED [ 60%]
tests/test_response.py::test_constructor_type_errors[args2-kwargs2-ListApiResponse] PASSED [ 60%]
tests/test_response.py::test_constructor_type_errors[args2-kwargs2-TextApiResponse] PASSED [ 60%]
tests/test_response.py::test_constructor_type_errors[args2-kwargs2-BinaryApiResponse] PASSED [ 61%]
tests/test_response.py::test_constructor_type_errors[args3-kwargs3-ObjectApiResponse] PASSED [ 61%]
tests/test_response.py::test_constructor_type_errors[args3-kwargs3-ListApiResponse] PASSED [ 61%]
tests/test_response.py::test_constructor_type_errors[args3-kwargs3-TextApiResponse] PASSED [ 62%]
tests/test_response.py::test_constructor_type_errors[args3-kwargs3-BinaryApiResponse] PASSED [ 62%]
tests/test_response.py::test_constructor_type_errors[args4-kwargs4-ObjectApiResponse] PASSED [ 62%]
tests/test_response.py::test_constructor_type_errors[args4-kwargs4-ListApiResponse] PASSED [ 63%]
tests/test_response.py::test_constructor_type_errors[args4-kwargs4-TextApiResponse] PASSED [ 63%]
tests/test_response.py::test_constructor_type_errors[args4-kwargs4-BinaryApiResponse] PASSED [ 63%]
tests/test_response.py::test_constructor_type_errors[args5-kwargs5-ObjectApiResponse] PASSED [ 64%]
tests/test_response.py::test_constructor_type_errors[args5-kwargs5-ListApiResponse] PASSED [ 64%]
tests/test_response.py::test_constructor_type_errors[args5-kwargs5-TextApiResponse] PASSED [ 65%]
tests/test_response.py::test_constructor_type_errors[args5-kwargs5-BinaryApiResponse] PASSED [ 65%]
tests/test_response.py::test_constructor_type_errors[args6-kwargs6-ObjectApiResponse] PASSED [ 65%]
tests/test_response.py::test_constructor_type_errors[args6-kwargs6-ListApiResponse] PASSED [ 66%]
tests/test_response.py::test_constructor_type_errors[args6-kwargs6-TextApiResponse] PASSED [ 66%]
tests/test_response.py::test_constructor_type_errors[args6-kwargs6-BinaryApiResponse] PASSED [ 66%]
tests/test_response.py::test_constructor_type_errors[args7-kwargs7-ObjectApiResponse] PASSED [ 67%]
tests/test_response.py::test_constructor_type_errors[args7-kwargs7-ListApiResponse] PASSED [ 67%]
tests/test_response.py::test_constructor_type_errors[args7-kwargs7-TextApiResponse] PASSED [ 67%]
tests/test_response.py::test_constructor_type_errors[args7-kwargs7-BinaryApiResponse] PASSED [ 68%]
tests/test_response.py::test_constructor_type_errors[args8-kwargs8-ObjectApiResponse] PASSED [ 68%]
tests/test_response.py::test_constructor_type_errors[args8-kwargs8-ListApiResponse] PASSED [ 68%]
tests/test_response.py::test_constructor_type_errors[args8-kwargs8-TextApiResponse] PASSED [ 69%]
tests/test_response.py::test_constructor_type_errors[args8-kwargs8-BinaryApiResponse] PASSED [ 69%]
tests/test_response.py::test_constructor_type_errors[args9-kwargs9-ObjectApiResponse] PASSED [ 69%]
tests/test_response.py::test_constructor_type_errors[args9-kwargs9-ListApiResponse] PASSED [ 70%]
tests/test_response.py::test_constructor_type_errors[args9-kwargs9-TextApiResponse] PASSED [ 70%]
tests/test_response.py::test_constructor_type_errors[args9-kwargs9-BinaryApiResponse] PASSED [ 71%]
tests/test_response.py::test_constructor_type_errors[args10-kwargs10-ObjectApiResponse] PASSED [ 71%]
tests/test_response.py::test_constructor_type_errors[args10-kwargs10-ListApiResponse] PASSED [ 71%]
tests/test_response.py::test_constructor_type_errors[args10-kwargs10-TextApiResponse] PASSED [ 72%]
tests/test_response.py::test_constructor_type_errors[args10-kwargs10-BinaryApiResponse] PASSED [ 72%]
tests/test_response.py::test_constructor_allowed PASSED                  [ 72%]
tests/test_response.py::test_pickle[TextApiResponse-Hello World] PASSED  [ 73%]
tests/test_response.py::test_pickle[BinaryApiResponse-Hello World] PASSED [ 73%]
tests/test_response.py::test_pickle[ObjectApiResponse-body2] PASSED      [ 73%]
tests/test_response.py::test_pickle[ListApiResponse-body3] PASSED        [ 74%]
tests/test_serializer.py::test_date_serialization[JsonSerializer] PASSED [ 74%]
tests/test_serializer.py::test_date_serialization[OrjsonSerializer] PASSED [ 74%]
tests/test_serializer.py::test_decimal_serialization[JsonSerializer] PASSED [ 75%]
tests/test_serializer.py::test_decimal_serialization[OrjsonSerializer] PASSED [ 75%]
tests/test_serializer.py::test_uuid_serialization[JsonSerializer] PASSED [ 75%]
tests/test_serializer.py::test_uuid_serialization[OrjsonSerializer] PASSED [ 76%]
tests/test_serializer.py::test_serializes_nan PASSED                     [ 76%]
tests/test_serializer.py::test_raises_serialization_error_on_dump_error[JsonSerializer] PASSED [ 77%]
tests/test_serializer.py::test_raises_serialization_error_on_dump_error[OrjsonSerializer] PASSED [ 77%]
tests/test_serializer.py::test_raises_serialization_error_on_load_error[JsonSerializer] PASSED [ 77%]
tests/test_serializer.py::test_raises_serialization_error_on_load_error[OrjsonSerializer] PASSED [ 78%]
tests/test_serializer.py::test_json_unicode_is_handled[JsonSerializer] PASSED [ 78%]
tests/test_serializer.py::test_json_unicode_is_handled[OrjsonSerializer] PASSED [ 78%]
tests/test_serializer.py::test_text_unicode_is_handled PASSED            [ 79%]
tests/test_serializer.py::test_json_unicode_surrogates_handled PASSED    [ 79%]
tests/test_serializer.py::test_text_unicode_surrogates_handled[JsonSerializer] PASSED [ 79%]
tests/test_serializer.py::test_text_unicode_surrogates_handled[OrjsonSerializer] PASSED [ 80%]
tests/test_serializer.py::test_deserializes_json_by_default PASSED       [ 80%]
tests/test_serializer.py::test_deserializes_text_with_correct_ct PASSED  [ 80%]
tests/test_serializer.py::test_raises_serialization_error_on_unknown_mimetype PASSED [ 81%]
tests/test_serializer.py::test_raises_improperly_configured_when_default_mimetype_cannot_be_deserialized PASSED [ 81%]
tests/test_serializer.py::test_text_asterisk_works_for_all_text_types PASSED [ 81%]
tests/test_serializer.py::test_ndjson_loads[False] PASSED                [ 82%]
tests/test_serializer.py::test_ndjson_loads[\n] PASSED                   [ 82%]
tests/test_serializer.py::test_ndjson_loads[\r\n] PASSED                 [ 83%]
tests/test_serializer.py::test_ndjson_dumps PASSED                       [ 83%]
tests/test_transport.py::test_transport_close_node_pool PASSED           [ 83%]
tests/test_transport.py::test_request_with_custom_user_agent_header PASSED [ 84%]
tests/test_transport.py::test_body_gets_encoded_into_bytes PASSED        [ 84%]
tests/test_transport.py::test_body_bytes_get_passed_untouched PASSED     [ 84%]
tests/test_transport.py::test_empty_response_with_content_type PASSED    [ 85%]
tests/test_transport.py::test_kwargs_passed_on_to_node_pool PASSED       [ 85%]
tests/test_transport.py::test_request_will_fail_after_x_retries PASSED   [ 85%]
tests/test_transport.py::test_retry_on_timeout[True] PASSED              [ 86%]
tests/test_transport.py::test_retry_on_timeout[False] PASSED             [ 86%]
tests/test_transport.py::test_retry_on_status PASSED                     [ 86%]
tests/test_transport.py::test_failed_connection_will_be_marked_as_dead PASSED [ 87%]
tests/test_transport.py::test_resurrected_connection_will_be_marked_as_live_on_success PASSED [ 87%]
tests/test_transport.py::test_sniff_on_node_failure_error_doesnt_raise PASSED [ 87%]
tests/test_transport.py::test_transport_client_meta_node_class[urllib3] PASSED [ 88%]
tests/test_transport.py::test_transport_client_meta_node_class[requests] PASSED [ 88%]
tests/test_transport.py::test_transport_client_meta_node_class[Urllib3HttpNode] PASSED [ 89%]
tests/test_transport.py::test_transport_client_meta_node_class[RequestsHttpNode] PASSED [ 89%]
tests/test_transport.py::test_transport_and_node_are_sync[aiohttp] PASSED [ 89%]
tests/test_transport.py::test_transport_and_node_are_sync[AiohttpHttpNode] PASSED [ 90%]
tests/test_transport.py::test_client_meta_header PASSED                  [ 90%]
tests/test_transport.py::test_client_meta_header_extras PASSED           [ 90%]
tests/test_transport.py::test_sniff_on_start PASSED                      [ 91%]
tests/test_transport.py::test_sniff_before_requests PASSED               [ 91%]
tests/test_transport.py::test_sniff_on_node_failure PASSED               [ 91%]
tests/test_transport.py::test_error_with_sniffing_enabled_without_callback[kwargs0] PASSED [ 92%]
tests/test_transport.py::test_error_with_sniffing_enabled_without_callback[kwargs1] PASSED [ 92%]
tests/test_transport.py::test_error_with_sniffing_enabled_without_callback[kwargs2] PASSED [ 92%]
tests/test_transport.py::test_error_sniffing_callback_without_sniffing_enabled PASSED [ 93%]
tests/test_transport.py::test_heterogeneous_node_config_warning_with_sniffing PASSED [ 93%]
tests/test_transport.py::test_sniff_error_resets_lock_and_last_sniffed_at PASSED [ 93%]
tests/test_transport.py::test_sniff_on_start_no_results_errors PASSED    [ 94%]
tests/test_transport.py::test_threading_test[1] PASSED                   [ 94%]
tests/test_transport.py::test_threading_test[8] PASSED                   [ 95%]
tests/test_utils.py::test_is_ipaddress[::1] PASSED                       [ 95%]
tests/test_utils.py::test_is_ipaddress[::] PASSED                        [ 95%]
tests/test_utils.py::test_is_ipaddress[FE80::8939:7684:D84b:a5A4%251_0] PASSED [ 96%]
tests/test_utils.py::test_is_ipaddress[127.0.0.1_0] PASSED               [ 96%]
tests/test_utils.py::test_is_ipaddress[8.8.8.8] PASSED                   [ 96%]
tests/test_utils.py::test_is_ipaddress[127.0.0.1_1] PASSED               [ 97%]
tests/test_utils.py::test_is_ipaddress[FE80::8939:7684:D84b:a5A4%251_1] PASSED [ 97%]
tests/test_utils.py::test_is_ipaddress[FE80::8939:7684:D84b:a5A4%251_2] PASSED [ 97%]
tests/test_utils.py::test_is_ipaddress[FE80::8939:7684:D84b:a5A4%19_0] PASSED [ 98%]
tests/test_utils.py::test_is_ipaddress[FE80::8939:7684:D84b:a5A4%19_1] PASSED [ 98%]
tests/test_utils.py::test_is_not_ipaddress[www.python.org0] PASSED       [ 98%]
tests/test_utils.py::test_is_not_ipaddress[www.python.org1] PASSED       [ 99%]
tests/test_utils.py::test_is_not_ipaddress[v2.sg.media-imdb.com0] PASSED [ 99%]
tests/test_utils.py::test_is_not_ipaddress[v2.sg.media-imdb.com1] PASSED [100%]

=================================== FAILURES ===================================
__________________________ test_sniff_before_requests __________________________

    @pytest.mark.asyncio
    async def test_sniff_before_requests():
        calls = []
    
        def sniff_callback(*args):
            nonlocal calls
            calls.append(args)
            return []
    
        t = AsyncTransport(
            [NodeConfig("http", "localhost", 80)],
            node_class=AsyncDummyNode,
            sniff_before_requests=True,
            sniff_callback=sniff_callback,
        )
        assert len(calls) == 0
    
        await t.perform_request("GET", "/")
>       await t._sniffing_task
E       TypeError: object NoneType can't be used in 'await' expression

tests/async_/test_async_transport.py:432: TypeError
__________________________ test_sniff_on_node_failure __________________________

    @pytest.mark.asyncio
    async def test_sniff_on_node_failure():
        calls = []
    
        def sniff_callback(*args):
            nonlocal calls
            calls.append(args)
            return []
    
        t = AsyncTransport(
            [
                NodeConfig("http", "localhost", 80),
                NodeConfig("http", "localhost", 81, _extras={"status": 500}),
            ],
            randomize_nodes_in_pool=False,
            node_selector_class="round_robin",
            node_class=AsyncDummyNode,
            max_retries=1,
            sniff_on_node_failure=True,
            sniff_callback=sniff_callback,
        )
        assert t._sniffing_task is None
        assert len(calls) == 0
    
        await t.perform_request("GET", "/")  # 200
        assert t._sniffing_task is None
        assert len(calls) == 0
    
        await t.perform_request("GET", "/")  # 500
>       await t._sniffing_task
E       TypeError: object NoneType can't be used in 'await' expression

tests/async_/test_async_transport.py:469: TypeError
------------------------------ Captured log call -------------------------------
WARNING  elastic_transport.node_pool:_node_pool.py:249 Node <AsyncDummyNode(http://localhost:81)> has failed for 1 times in a row, putting on 1 second timeout
=========================== short test summary info ============================
FAILED tests/async_/test_async_transport.py::test_sniff_before_requests - TypeError: object NoneType can't be used in 'await' expression
FAILED tests/async_/test_async_transport.py::test_sniff_on_node_failure - TypeError: object NoneType can't be used in 'await' expression
========== 2 failed, 279 passed, 179 deselected, 2 xfailed in 11.66s ===========
```
### Additional context

_No response_

### System metadata

Unknown, built on nixbuild.net.

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456677
