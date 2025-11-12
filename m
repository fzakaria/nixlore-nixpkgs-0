From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Wed, 12 Nov 2025 22:47:37 +0000
Message-ID: <461064.c3524218773@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3524218773
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly the test passed when building again, but it now segmentation faults instead:
```text
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/x9r38499iv7jgq2450hdmi23l79zkyxj-frigate-0.16.2-source
source root is frigate-0.16.2-source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "frigate-0.16.2-source/web/vite.config.ts"
Running phase: patchPhase
applying patch /nix/store/c054sv8yjy2r16hjaa84f3m0vfbanbfk-constants.patch
patching file frigate/comms/webpush.py
applying patch /nix/store/6j7xj47jirmvkw073wpiqrih66i6asnf-b86e6e484f64bd43b64d7adebe78671a7a426edb.patch
patching file frigate/data_processing/common/face/model.py
Hunk #1 succeeded at 9 with fuzz 2.
Hunk #2 succeeded at 170 (offset -2 lines).
Hunk #3 succeeded at 280 (offset -2 lines).
applying patch /nix/store/xpjx9qi0c9xvil610yb9qyg0hb1cxr1l-ffmpeg.patch
patching file frigate/config/camera/ffmpeg.py
Hunk #2 succeeded at 71 (offset 1 line).
patching file frigate/record/export.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8fxgz8qzg0dpy89kj6vcd4wjrbdyxmrr-frigate-0.16.2
checking for references to /build/ in /nix/store/8fxgz8qzg0dpy89kj6vcd4wjrbdyxmrr-frigate-0.16.2...
patching script interpreter paths in /nix/store/8fxgz8qzg0dpy89kj6vcd4wjrbdyxmrr-frigate-0.16.2
stripping (with command strip and flags -S -p) in  /nix/store/8fxgz8qzg0dpy89kj6vcd4wjrbdyxmrr-frigate-0.16.2/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_plus_labelmap\)
============================= test session starts ==============================
platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/frigate-0.16.2-source
configfile: pyproject.toml
plugins: anyio-4.11.0, typeguard-4.4.4
collected 166 items / 1 deselected / 165 selected                              

frigate/test/http_api/test_http_app.py .                                 [  0%]
frigate/test/http_api/test_http_event.py ...........                     [  7%]
frigate/test/http_api/test_http_review.py .............................. [ 25%]
.                                                                        [ 26%]
frigate/test/test_birdseye.py .....                                      [ 29%]
frigate/test/test_camera_pw.py .....                                     [ 32%]
frigate/test/test_config.py ............................................ [ 58%]
........                                                                 [ 63%]
frigate/test/test_copy_yuv_to_position.py ...                            [ 65%]
frigate/test/test_ffmpeg_presets.py ..........                           [ 71%]
frigate/test/test_gpu_stats.py ..                                        [ 72%]
frigate/test/test_http.py .........                                      [ 78%]
frigate/test/test_obects.py .                                            [ 78%]
frigate/test/test_object_detector.py ....                                [ 81%]
frigate/test/test_record_retention.py ....                               [ 83%]
frigate/test/test_reduce_boxes.py ....                                   [ 86%]
frigate/test/test_storage.py ....                                        [ 88%]
frigate/test/test_video.py ................                              [ 98%]
frigate/test/test_yuv_region_2_rgb.py ...                                [100%]

=============================== warnings summary ===============================
../../nix/store/jx4jpk43cwxg6had7g616fz00hk9d325-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:22
  /nix/store/jx4jpk43cwxg6had7g616fz00hk9d325-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:22: DeprecationWarning: Please import `convolve` from the `scipy.ndimage` namespace; the `scipy.ndimage.filters` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.filters import convolve

../../nix/store/jx4jpk43cwxg6had7g616fz00hk9d325-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:23
  /nix/store/jx4jpk43cwxg6had7g616fz00hk9d325-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:23: DeprecationWarning: Please import `shift` from the `scipy.ndimage` namespace; the `scipy.ndimage.interpolation` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.interpolation import shift

frigate/test/test_camera_pw.py:12
  /build/frigate-0.16.2-source/frigate/test/test_camera_pw.py:12: SyntaxWarning: invalid escape sequence '\{'
    "rtsp://user:password`~!@#$%^&*()-_;',.<>:\"\{\}\[\]@@192.168.0.2:554/live"

frigate/test/http_api/test_http_app.py: 30 warnings
frigate/test/http_api/test_http_event.py: 330 warnings
frigate/test/http_api/test_http_review.py: 930 warnings
frigate/test/test_http.py: 270 warnings
frigate/test/test_storage.py: 120 warnings
  /nix/store/wr284nya7ndfl4amdbq84c4h9fs1jkgi-python3.13-peewee-3.18.2/lib/python3.13/site-packages/peewee.py:6439: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    dd[field_name] = default()

frigate/test/http_api/test_http_app.py: 1 warning
frigate/test/http_api/test_http_event.py: 11 warnings
frigate/test/http_api/test_http_review.py: 31 warnings
frigate/test/test_http.py: 9 warnings
frigate/test/test_storage.py: 4 warnings
  <string>:7: DeprecationWarning: change_columns is depricated. Use change_fields instead.

frigate/test/http_api/test_http_app.py: 1 warning
frigate/test/http_api/test_http_event.py: 11 warnings
frigate/test/http_api/test_http_review.py: 31 warnings
frigate/test/test_http.py: 9 warnings
frigate/test/test_storage.py: 4 warnings
  <string>:77: DeprecationWarning: python is depricated. Use run instead.

frigate/test/http_api/test_http_app.py: 2 warnings
frigate/test/http_api/test_http_event.py: 11 warnings
frigate/test/http_api/test_http_review.py: 31 warnings
frigate/test/test_http.py: 9 warnings
  /build/frigate-0.16.2-source/frigate/api/fastapi_app.py:96: DeprecationWarning: 
          on_event is deprecated, use lifespan event handlers instead.
  
          Read more about it in the
          [FastAPI docs for Lifespan Events](https://fastapi.tiangolo.com/advanced/events/).
          
    @app.on_event("startup")

frigate/test/http_api/test_http_app.py: 2 warnings
frigate/test/http_api/test_http_event.py: 11 warnings
frigate/test/http_api/test_http_review.py: 31 warnings
frigate/test/test_http.py: 9 warnings
  /nix/store/k75a8yyqrmh5zaankgnvdpjg76lzhjff-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/applications.py:4495: DeprecationWarning: 
          on_event is deprecated, use lifespan event handlers instead.
  
          Read more about it in the
          [FastAPI docs for Lifespan Events](https://fastapi.tiangolo.com/advanced/events/).
          
    return self.router.on_event(event_type)

frigate/test/http_api/test_http_event.py: 16 warnings
frigate/test/test_http.py: 3 warnings
  /build/frigate-0.16.2-source/frigate/api/event.py:95: DeprecationWarning: deprecated
    include_thumbnails = params.include_thumbnails

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_given_tensor_input_should_return_lfiltered_detections
  /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:119: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_call_api_detect_raw_with_transposed_tensor
  /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:70: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
  /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    detector_config=parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
frigate/test/test_object_detector.py::TestLocalObjectDetector::test_localdetectorprocess_should_only_create_specified_detector_type
  /build/frigate-0.16.2-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.11/migration/
    test_cfg = parse_obj_as(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
========= 165 passed, 1 deselected, 1931 warnings in 65.39s (0:01:05) ==========
/nix/store/ab4v2qp7q426zrizz38d4jfx025xifdf-pytest-check-hook/nix-support/setup-hook: line 23:   541 Segmentation fault         (core dumped) /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 "${flagsArray[@]}"
```
