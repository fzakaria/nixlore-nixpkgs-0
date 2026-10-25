From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poetry 2.5.1: test error from unmaintained dependency on Darwin
Date: Sun, 25 Oct 2026 16:14:41 +0000
Message-ID: <578875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578875
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to install poetry on a macOS system, the tests of package `python314Packages.cherrypy` (18.10.0) fail, impeding poetry from being installed. Since that package has no maintainers, I'm opening the issue for poetry itself (which is what is defined in my nix configuration).

### Steps to reproduce

Try building a Nix derivation following `nixos-unstable` that contains `poetry` in its systemPackages.

### Expected behaviour

It should install without errors.

### Screenshots

_No response_

### Relevant log output
```console
python3.14-cherrypy> cherrypy/test/test_logging.py::test_normal_return FAILED                 [ 49%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_normal_yield FAILED                  [ 49%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_custom_log_format FAILED             [ 49%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_utc_in_timez PASSED                  [ 50%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_timez_log_format FAILED              [ 50%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_UUIDv4_parameter_log_format FAILED   [ 50%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_escaped_output FAILED                [ 51%]
python3.14-cherrypy> cherrypy/test/test_logging.py::test_tracebacks FAILED                    [ 51%]
python3.14-cherrypy> cherrypy/test/test_mime.py::MultipartTest::test_multipart PASSED         [ 52%]
python3.14-cherrypy> cherrypy/test/test_mime.py::MultipartTest::test_multipart_form_data PASSED [ 52%]
python3.14-cherrypy> cherrypy/test/test_mime.py::MultipartTest::test_gc <- cherrypy/test/helper.py PASSED [ 52%]
python3.14-cherrypy> cherrypy/test/test_mime.py::SafeMultipartHandlingTest::test_Flash_Upload PASSED [ 53%]
python3.14-cherrypy> cherrypy/test/test_mime.py::SafeMultipartHandlingTest::test_gc <- cherrypy/test/helper.py PASSED [ 53%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::ResponseHeadersTest::testResponseHeaders PASSED [ 53%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::ResponseHeadersTest::testResponseHeadersDecorator PASSED [ 54%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::ResponseHeadersTest::test_gc <- cherrypy/test/helper.py PASSED [ 54%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::RefererTest::testReferer PASSED        [ 55%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::RefererTest::test_gc <- cherrypy/test/helper.py PASSED [ 55%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::AcceptTest::test_Accept_Tool PASSED    [ 55%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::AcceptTest::test_accept_selection PASSED [ 56%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::AcceptTest::test_gc <- cherrypy/test/helper.py PASSED [ 56%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::AutoVaryTest::testAutoVary PASSED      [ 56%]
python3.14-cherrypy> cherrypy/test/test_misc_tools.py::AutoVaryTest::test_gc <- cherrypy/test/helper.py PASSED [ 57%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::testExpose PASSED [ 57%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::testKeywords PASSED [ 58%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::testMethodDispatch PASSED [ 58%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::testObjectMapping PASSED [ 58%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::testPositionalParams PASSED [ 59%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::testTreeMounting PASSED [ 59%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::test_redir_using_url PASSED [ 60%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::test_translate PASSED [ 60%]
python3.14-cherrypy> cherrypy/test/test_objectmapping.py::ObjectMappingTest::test_gc <- cherrypy/test/helper.py PASSED [ 60%]
python3.14-cherrypy> cherrypy/test/test_params.py::ParamsTest::test_error PASSED              [ 61%]
python3.14-cherrypy> cherrypy/test/test_params.py::ParamsTest::test_pass PASSED               [ 61%]
python3.14-cherrypy> cherrypy/test/test_params.py::ParamsTest::test_syntax PASSED             [ 61%]
python3.14-cherrypy> cherrypy/test/test_params.py::ParamsTest::test_gc <- cherrypy/test/helper.py PASSED [ 62%]
python3.14-cherrypy> cherrypy/test/test_proxy.py::ProxyTest::testProxy PASSED                 [ 62%]
python3.14-cherrypy> cherrypy/test/test_proxy.py::ProxyTest::test_no_base_port_in_host PASSED [ 63%]
python3.14-cherrypy> cherrypy/test/test_proxy.py::ProxyTest::test_gc <- cherrypy/test/helper.py PASSED [ 63%]
python3.14-cherrypy> cherrypy/test/test_refleaks.py::ReferenceTests::test_threadlocal_garbage SKIPPED [ 63%]
python3.14-cherrypy> cherrypy/test/test_refleaks.py::ReferenceTests::test_gc <- cherrypy/test/helper.py PASSED [ 64%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testAbsoluteURIPathInfo PASSED [ 64%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testEmptyThreadlocals PASSED [ 64%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testExpect PASSED [ 65%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testHeaderElements PASSED [ 65%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testParamErrors PASSED [ 66%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testParams PASSED [ 66%]
python3.14-dulwich> ......s...............s......s...............s......s...............     [ 15%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::testRelativeURIPathInfo PASSED [ 66%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_CONNECT_method PASSED [ 67%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_CONNECT_method_invalid_authority PASSED [ 67%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_basic_HTTPMethods PASSED [ 67%]
python3.14-dulwich> tests/compat/test_commit_graph.py ........                               [ 15%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_dangerous_host PASSED [ 68%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_encoded_headers PASSED [ 68%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_header_presence PASSED [ 69%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_per_request_uuid4 PASSED [ 69%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_repeated_headers PASSED [ 69%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_scheme PASSED [ 70%]
python3.14-cherrypy> cherrypy/test/test_request_obj.py::RequestObjectTests::test_gc <- cherrypy/test/helper.py PASSED [ 70%]
python3.14-cherrypy> cherrypy/test/test_routes.py::RoutesDispatchTest::test_Routes_Dispatch SKIPPED [ 70%]
python3.14-cherrypy> cherrypy/test/test_routes.py::RoutesDispatchTest::test_gc <- cherrypy/test/helper.py SKIPPED [ 71%]
python3.14-cherrypy> cherrypy/test/test_session.py::SessionTest::test_0_Session PASSED        [ 71%]
python3.14-cherrypy> cherrypy/test/test_session.py::SessionTest::test_5_Error_paths PASSED    [ 72%]
python3.14-cherrypy> cherrypy/test/test_session.py::SessionTest::test_6_regenerate PASSED     [ 72%]
python3.14-cherrypy> cherrypy/test/test_session.py::SessionTest::test_7_session_cookies PASSED [ 72%]
python3.14-cherrypy> cherrypy/test/test_session.py::SessionTest::test_8_Ram_Cleanup PASSED    [ 73%]
python3.14-cherrypy> cherrypy/test/test_session.py::SessionTest::test_gc <- cherrypy/test/helper.py PASSED [ 73%]
python3.14-cherrypy> cherrypy/test/test_session.py::MemcachedSessionTest::test_0_Session SKIPPED [ 73%]
python3.14-cherrypy> cherrypy/test/test_session.py::MemcachedSessionTest::test_1_Concurrency SKIPPED [ 74%]
python3.14-cherrypy> cherrypy/test/test_session.py::MemcachedSessionTest::test_5_Error_paths SKIPPED [ 74%]
python3.14-cherrypy> cherrypy/test/test_session.py::MemcachedSessionTest::test_gc <- cherrypy/test/helper.py SKIPPED [ 75%]
python3.14-cherrypy> cherrypy/test/test_sessionauthenticate.py::SessionAuthenticateTest::testSessionAuthenticate PASSED [ 75%]
python3.14-cherrypy> cherrypy/test/test_sessionauthenticate.py::SessionAuthenticateTest::test_gc <- cherrypy/test/helper.py PASSED [ 75%]
python3.14-dulwich> tests/compat/test_dumb.py ............                                   [ 15%]
python3.14-cherrypy> cherrypy/test/test_states.py::ServerStateTests::test_0_NormalStateFlow PASSED [ 76%]
python3.14-cherrypy> cherrypy/test/test_states.py::ServerStateTests::test_1_Restart PASSED    [ 76%]
python3.14-dulwich> tests/compat/test_gc.py ..                                               [ 15%]
python3.14-cherrypy> cherrypy/test/test_states.py::ServerStateTests::test_5_Start_Error PASSED [ 76%]
python3.14-dulwich> tests/compat/test_index.py ......................                        [ 16%]
python3.14-cherrypy> cherrypy/test/test_states.py::ServerStateTests::test_gc <- cherrypy/test/helper.py PASSED [ 77%]
python3.14-cherrypy> cherrypy/test/test_states.py::PluginTests::test_gc <- cherrypy/test/helper.py PASSED [ 77%]
python3.14-dulwich> tests/compat/test_lfs.py sssssssssssssss                                 [ 16%]
python3.14-cherrypy> cherrypy/test/test_states.py::SignalHandlingTests::test_SIGHUP_tty PASSED [ 78%]
python3.14-dulwich> tests/compat/test_midx.py .......                                        [ 17%]
python3.14-dulwich> tests/compat/test_pack.py .s.....                                        [ 17%]
python3.14-cherrypy> cherrypy/test/test_states.py::SignalHandlingTests::test_SIGTERM PASSED   [ 78%]
python3.14-cherrypy> cherrypy/test/test_states.py::SignalHandlingTests::test_signal_handler_unsubscribe PASSED [ 78%]
python3.14-cherrypy> cherrypy/test/test_states.py::SignalHandlingTests::test_gc <- cherrypy/test/helper.py PASSED [ 79%]
python3.14-dulwich> tests/compat/test_partial_clone.py .......                               [ 17%]
python3.14-dulwich> tests/compat/test_patch.py ....                                          [ 17%]
python3.14-dulwich> tests/compat/test_porcelain.py sssss                                     [ 17%]
python3.14-cherrypy> cherrypy/test/test_states.py::test_safe_wait_INADDR_ANY PASSED           [ 79%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_755_vhost PASSED          [ 80%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_config_errors PASSED      [ 80%]
python3.14-dulwich> tests/compat/test_reftable.py ................                           [ 17%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_error_page_with_serve_file PASSED [ 80%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_fallthrough PASSED        [ 81%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_index PASSED              [ 81%]
python3.14-dulwich> tests/compat/test_repository.py ........................                 [ 18%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_modif PASSED              [ 81%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_null_bytes PASSED         [ 82%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_security PASSED           [ 82%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_serve_bytesio PASSED      [ 83%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_serve_fileobj PASSED      [ 83%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_static PASSED             [ 83%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_static_longpath SKIPPED   [ 84%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_unicode PASSED            [ 84%]
python3.14-cherrypy> cherrypy/test/test_static.py::StaticTest::test_gc <- cherrypy/test/helper.py PASSED [ 84%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testBareHooks PASSED             [ 85%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testCombinedTools PASSED         [ 85%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testDecorator PASSED             [ 86%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testEndRequestOnDrop PASSED      [ 86%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testGuaranteedHooks PASSED       [ 86%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testHandlerWrapperTool PASSED    [ 87%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testToolWithConfig PASSED        [ 87%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::testWarnToolOn PASSED            [ 87%]
python3.14-cherrypy> cherrypy/test/test_tools.py::ToolTests::test_gc <- cherrypy/test/helper.py PASSED [ 88%]
python3.14-cherrypy> cherrypy/test/test_tools.py::SessionAuthTest::test_login_screen_returns_bytes PASSED [ 88%]
python3.14-cherrypy> cherrypy/test/test_tools.py::TestHooks::test_priorities PASSED           [ 89%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test01HelloWorld PASSED   [ 89%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test02ExposeMethods PASSED [ 89%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test03GetAndPost PASSED   [ 90%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test04ComplexSite PASSED  [ 90%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test05DerivedObjects PASSED [ 90%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test06DefaultMethod PASSED [ 91%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test07Sessions PASSED     [ 91%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test08GeneratorsAndYield PASSED [ 92%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test09Files PASSED        [ 92%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test10HTTPErrors PASSED   [ 92%]
python3.14-cherrypy> cherrypy/test/test_tutorials.py::TutorialTest::test_gc <- cherrypy/test/helper.py PASSED [ 93%]
python3.14-cherrypy> cherrypy/test/test_virtualhost.py::VirtualHostTest::testVirtualHost PASSED [ 93%]
python3.14-cherrypy> cherrypy/test/test_virtualhost.py::VirtualHostTest::test_VHost_plus_Static PASSED [ 93%]
python3.14-dulwich> tests/compat/test_server.py .............................                [ 19%]
python3.14-cherrypy> cherrypy/test/test_virtualhost.py::VirtualHostTest::test_gc <- cherrypy/test/helper.py PASSED [ 94%]
python3.14-dulwich> tests/compat/test_sha256.py .........                                    [ 19%]
python3.14-cherrypy> cherrypy/test/test_wsgi_ns.py::WSGI_Namespace_Test::test_pipeline PASSED [ 94%]
python3.14-dulwich> tests/compat/test_sha256_packs.py ....                                   [ 19%]
python3.14-dulwich> tests/compat/test_utils.py .....                                         [ 19%]
python3.14-cherrypy> cherrypy/test/test_wsgi_ns.py::WSGI_Namespace_Test::test_gc <- cherrypy/test/helper.py PASSED [ 95%]
python3.14-cherrypy> cherrypy/test/test_wsgi_unix_socket.py::WSGI_UnixSocket_Test::test_internal_error PASSED [ 95%]
python3.14-cherrypy> cherrypy/test/test_wsgi_unix_socket.py::WSGI_UnixSocket_Test::test_not_found PASSED [ 95%]
python3.14-cherrypy> cherrypy/test/test_wsgi_unix_socket.py::WSGI_UnixSocket_Test::test_simple_request PASSED [ 96%]
python3.14-cherrypy> cherrypy/test/test_wsgi_unix_socket.py::WSGI_UnixSocket_Test::test_gc <- cherrypy/test/helper.py PASSED [ 96%]
python3.14-cherrypy> cherrypy/test/test_wsgi_vhost.py::WSGI_VirtualHost_Test::test_welcome PASSED [ 96%]
python3.14-cherrypy> cherrypy/test/test_wsgi_vhost.py::WSGI_VirtualHost_Test::test_gc <- cherrypy/test/helper.py PASSED [ 97%]
python3.14-cherrypy> cherrypy/test/test_wsgiapps.py::WSGIGraftTests::test_01_standard_app PASSED [ 97%]
python3.14-cherrypy> cherrypy/test/test_wsgiapps.py::WSGIGraftTests::test_04_pure_wsgi PASSED [ 98%]
python3.14-cherrypy> cherrypy/test/test_wsgiapps.py::WSGIGraftTests::test_05_wrapped_cp_app PASSED [ 98%]
python3.14-cherrypy> cherrypy/test/test_wsgiapps.py::WSGIGraftTests::test_06_empty_string_app PASSED [ 98%]
python3.14-cherrypy> cherrypy/test/test_wsgiapps.py::WSGIGraftTests::test_gc <- cherrypy/test/helper.py PASSED [ 99%]
python3.14-cherrypy> cherrypy/test/test_xmlrpc.py::XmlRpcTest::testXmlRpc PASSED              [ 99%]
python3.14-cherrypy> cherrypy/test/test_xmlrpc.py::XmlRpcTest::test_gc <- cherrypy/test/helper.py PASSED [100%]
python3.14-cherrypy>
python3.14-cherrypy> =================================== FAILURES ===================================
python3.14-cherrypy> ______________________________ test_normal_return ______________________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:109: running the test EXITED with status 70
python3.14-cherrypy> ______________________________ test_normal_yield _______________________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:143: running the test EXITED with status 70
python3.14-cherrypy> ____________________________ test_custom_log_format ____________________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:174: running the test EXITED with status 70
python3.14-cherrypy> ____________________________ test_timez_log_format _____________________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:227: running the test EXITED with status 70
python3.14-cherrypy> _______________________ test_UUIDv4_parameter_log_format _______________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:261: running the test EXITED with status 70
python3.14-cherrypy> _____________________________ test_escaped_output ______________________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:274: running the test EXITED with status 70
python3.14-cherrypy> _______________________________ test_tracebacks ________________________________
python3.14-cherrypy> /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:304: running the test EXITED with status 70
python3.14-cherrypy> - generated xml file: /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/.test-results/pytest/results.xml -
python3.14-cherrypy> ============================= slowest 10 durations =============================
python3.14-cherrypy> 4.24s call     cherrypy/test/test_session.py::SessionTest::test_0_Session
python3.14-cherrypy> 3.53s call     cherrypy/test/test_states.py::SignalHandlingTests::test_SIGTERM
python3.14-cherrypy> 2.51s call     cherrypy/test/test_session.py::SessionTest::test_7_session_cookies
python3.14-cherrypy> 2.46s call     cherrypy/test/test_states.py::ServerStateTests::test_5_Start_Error
python3.14-cherrypy> 2.19s call     cherrypy/test/test_states.py::test_safe_wait_INADDR_ANY
python3.14-cherrypy> 1.79s call     cherrypy/test/test_states.py::SignalHandlingTests::test_SIGHUP_tty
python3.14-cherrypy> 1.55s call     cherrypy/test/test_states.py::SignalHandlingTests::test_signal_handler_unsubscribe
python3.14-cherrypy> 1.33s call     cherrypy/test/test_bus.py::test_wait
python3.14-cherrypy> 1.19s call     cherrypy/test/test_states.py::ServerStateTests::test_0_NormalStateFlow
python3.14-cherrypy> 1.05s call     cherrypy/test/test_caching.py::CacheTest::test_cache_control
python3.14-cherrypy> =========================== short test summary info ============================
python3.14-cherrypy> SKIPPED [1] cherrypy/test/helper.py:316: skipped (not running HTTPS)...
python3.14-cherrypy> SKIPPED [1] cherrypy/test/helper.py:316: queue issues; see #1474
python3.14-cherrypy> SKIPPED [1] cherrypy/test/test_routes.py:61: Install routes to test RoutesDispatcher code
python3.14-cherrypy> SKIPPED [1] cherrypy/test/helper.py:283: Install routes to test RoutesDispatcher code
python3.14-cherrypy> SKIPPED [1] cherrypy/test/test_session.py:467: memcached not available
python3.14-cherrypy> SKIPPED [1] cherrypy/test/test_session.py:497: memcached not available
python3.14-cherrypy> SKIPPED [1] cherrypy/test/test_session.py:539: memcached not available
python3.14-cherrypy> SKIPPED [1] cherrypy/test/helper.py:283: memcached not available
python3.14-cherrypy> SKIPPED [1] cherrypy/test/test_static.py:226: Windows only
python3.14-cherrypy> XFAIL cherrypy/test/test_bus.py::test_wait_publishes_periodically - continuous integration on macOS fails
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_normal_return - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:109: running the test EXITED with status 70
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_normal_yield - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:143: running the test EXITED with status 70
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_custom_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:174: running the test EXITED with status 70
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_timez_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:227: running the test EXITED with status 70
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_UUIDv4_parameter_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:261: running the test EXITED with status 70
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_escaped_output - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:274: running the test EXITED with status 70
python3.14-cherrypy> FAILED cherrypy/test/test_logging.py::test_tracebacks - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:304: running the test EXITED with status 70
python3.14-cherrypy> = 7 failed, 248 passed, 9 skipped, 30 deselected, 1 xfailed in 163.50s (0:02:43) =
error: builder for '/nix/store/4aq7wv598xmh7sf3y1vf6ajg63ihyq5q-python3.14-cherrypy-18.10.0.drv' failed with exit code 1;
       last 25 log lines:
       > 2.19s call     cherrypy/test/test_states.py::test_safe_wait_INADDR_ANY
       > 1.79s call     cherrypy/test/test_states.py::SignalHandlingTests::test_SIGHUP_tty
       > 1.55s call     cherrypy/test/test_states.py::SignalHandlingTests::test_signal_handler_unsubscribe
       > 1.33s call     cherrypy/test/test_bus.py::test_wait
       > 1.19s call     cherrypy/test/test_states.py::ServerStateTests::test_0_NormalStateFlow
       > 1.05s call     cherrypy/test/test_caching.py::CacheTest::test_cache_control
       > =========================== short test summary info ============================
       > SKIPPED [1] cherrypy/test/helper.py:316: skipped (not running HTTPS)...
       > SKIPPED [1] cherrypy/test/helper.py:316: queue issues; see #1474
       > SKIPPED [1] cherrypy/test/test_routes.py:61: Install routes to test RoutesDispatcher code
       > SKIPPED [1] cherrypy/test/helper.py:283: Install routes to test RoutesDispatcher code
       > SKIPPED [1] cherrypy/test/test_session.py:467: memcached not available
       > SKIPPED [1] cherrypy/test/test_session.py:497: memcached not available
       > SKIPPED [1] cherrypy/test/test_session.py:539: memcached not available
       > SKIPPED [1] cherrypy/test/helper.py:283: memcached not available
       > SKIPPED [1] cherrypy/test/test_static.py:226: Windows only
       > XFAIL cherrypy/test/test_bus.py::test_wait_publishes_periodically - continuous integration on macOS fails
       > FAILED cherrypy/test/test_logging.py::test_normal_return - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:109: running the test EXITED with status 70
       > FAILED cherrypy/test/test_logging.py::test_normal_yield - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:143: running the test EXITED with status 70
       > FAILED cherrypy/test/test_logging.py::test_custom_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:174: running the test EXITED with status 70
       > FAILED cherrypy/test/test_logging.py::test_timez_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:227: running the test EXITED with status 70
       > FAILED cherrypy/test/test_logging.py::test_UUIDv4_parameter_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:261: running the test EXITED with status 70
       > FAILED cherrypy/test/test_logging.py::test_escaped_output - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:274: running the test EXITED with status 70
       > FAILED cherrypy/test/test_logging.py::test_tracebacks - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:304: running the test EXITED with status 70
       > = 7 failed, 248 passed, 9 skipped, 30 deselected, 1 xfailed in 163.50s (0:02:43) =
       For full logs, run:
        nix log /nix/store/4aq7wv598xmh7sf3y1vf6ajg63ihyq5q-python3.14-cherrypy-18.10.0.drv
error: 1 dependencies of derivation '/nix/store/kiwd38al5xynsj5ldfad646gl9bsnfkv-python3.14-cachecontrol-0.14.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rz49nw0s7qf9szzalcsbk43fxx24ncvh-python3.14-poetry-2.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/npkghgcjmh7l39c215bhp0jq6cyvikfw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0bdsf9cwigm060pna9x1gbcwyg622j1-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/04gmvflj1qpvv9vy0afmxgd1bk0yv3nj-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2l598npsi7aj4ipkb2s0ma3w0dn8zz60-darwin-system-26.11.bb0b90d.drv' failed to build
┏━ 1 Errors:
┃ error: builder for '/nix/store/4aq7wv598xmh7sf3y1vf6ajg63ihyq5q-python3.14-cherrypy-18.10.0.drv' failed with exit code 1;
┃        last 25 log lines:
┃        > 2.19s call     cherrypy/test/test_states.py::test_safe_wait_INADDR_ANY
┃        > 1.79s call     cherrypy/test/test_states.py::SignalHandlingTests::test_SIGHUP_tty
┃        > 1.55s call     cherrypy/test/test_states.py::SignalHandlingTests::test_signal_handler_unsubscribe
┃        > 1.33s call     cherrypy/test/test_bus.py::test_wait
┃        > 1.19s call     cherrypy/test/test_states.py::ServerStateTests::test_0_NormalStateFlow
┃        > 1.05s call     cherrypy/test/test_caching.py::CacheTest::test_cache_control
┃        > =========================== short test summary info ============================
┃        > SKIPPED [1] cherrypy/test/helper.py:316: skipped (not running HTTPS)...
┃        > SKIPPED [1] cherrypy/test/helper.py:316: queue issues; see #1474
┃        > SKIPPED [1] cherrypy/test/test_routes.py:61: Install routes to test RoutesDispatcher code
┃        > SKIPPED [1] cherrypy/test/helper.py:283: Install routes to test RoutesDispatcher code
┃        > SKIPPED [1] cherrypy/test/test_session.py:467: memcached not available
┃        > SKIPPED [1] cherrypy/test/test_session.py:497: memcached not available
┃        > SKIPPED [1] cherrypy/test/test_session.py:539: memcached not available
┃        > SKIPPED [1] cherrypy/test/helper.py:283: memcached not available
┃        > SKIPPED [1] cherrypy/test/test_static.py:226: Windows only
┃        > XFAIL cherrypy/test/test_bus.py::test_wait_publishes_periodically - continuous integration on macOS fails
┃        > FAILED cherrypy/test/test_logging.py::test_normal_return - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:109: running the test EXITED with status 70
┃        > FAILED cherrypy/test/test_logging.py::test_normal_yield - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:143: running the test EXITED with status 70
┃        > FAILED cherrypy/test/test_logging.py::test_custom_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:174: running the test EXITED with status 70
┃        > FAILED cherrypy/test/test_logging.py::test_timez_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:227: running the test EXITED with status 70
┃        > FAILED cherrypy/test/test_logging.py::test_UUIDv4_parameter_log_format - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:261: running the test EXITED with status 70
┃        > FAILED cherrypy/test/test_logging.py::test_escaped_output - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:274: running the testEXITED with status 70
┃        > FAILED cherrypy/test/test_logging.py::test_tracebacks - /nix/var/nix/b/7ji2ia6mzphbz3wv6rmh6qamp5/cherrypy-18.10.0/cherrypy/test/test_logging.py:304: running the test EXITED with status 70
┃        > = 7 failed, 248 passed, 9 skipped, 30 deselected, 1 xfailed in 163.50s (0:02:43) =
┃        For full logs, run:
┃               nix log /nix/store/4aq7wv598xmh7sf3y1vf6ajg63ihyq5q-python3.14-cherrypy-18.10.0.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/bernardo/.config/nix/nix.conf:/Users/bernardo/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bernardo/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/p0fp464hfdkk5qaawj88mlji1a7p4xfi-lix-2.95.3/share`
 - nixpkgs: `/nix/store/2010s04mqpq7q1kch0ddc9b429s2vh9v-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@jbaum98 @dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578875
