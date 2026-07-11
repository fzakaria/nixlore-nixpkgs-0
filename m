From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: frigate
Date: Sat, 11 Jul 2026 08:04:53 +0000
Message-ID: <540663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540663
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Rebuild host after pulling latest `nixos-unstable`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337374847

### Relevant log output
```console
=================================== FAILURES ===================================
__________________ TestHttpReview.test_review_activity_motion __________________

self = <frigate.test.http_api.test_http_review.TestHttpReview testMethod=test_review_activity_motion>

    def test_review_activity_motion(self):
        now = int(datetime.now().timestamp())

        with AuthTestClient(self.app) as client:
            one_m = int((datetime.now() + timedelta(minutes=1)).timestamp())
            id = "123456.random"
            id2 = "123451.random"
            super().insert_mock_recording(id, now + 1, now + 2, motion=101)
            super().insert_mock_recording(id2, one_m + 1, one_m + 2, motion=200)
            params = {
                "after": now,
                "before": one_m + 3,
                "scale": 1,
            }
            response = client.get("/review/activity/motion", params=params)
            assert response.status_code == 200
            response_json = response.json()
            assert len(response_json) == 61
>           self.assertDictEqual(
                {"motion": 50.5, "camera": "front_door", "start_time": now + 1},
                response_json[0],
            )
E           AssertionError: {'motion': 50.5, 'camera': 'front_door', 'start_time': 1783756448} != {'start_time': 1, 'motion': 50.5, 'camera': 'front_door'}
E           - {'camera': 'front_door', 'motion': 50.5, 'start_time': 1783756448}
E           ?                                                         ---------
E
E           + {'camera': 'front_door', 'motion': 50.5, 'start_time': 1}

frigate/test/http_api/test_http_review.py:614: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  frigate.util.services:services.py:688 Did not detect hwaccel, using a GPU for accelerated video decoding is highly recommended
=============================== warnings summary ===============================
../../nix/store/b29hm3qwglra3c21nda4yq78lbfvm7ya-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:22
  /nix/store/b29hm3qwglra3c21nda4yq78lbfvm7ya-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:22: DeprecationWarning: Please import `convolve` from the `scipy.ndimage` namespace; the `scipy.ndimage.filters` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.filters import convolve

../../nix/store/b29hm3qwglra3c21nda4yq78lbfvm7ya-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:23
  /nix/store/b29hm3qwglra3c21nda4yq78lbfvm7ya-python3.13-filterpy-1.4.5-unstable-2022-08-23/lib/python3.13/site-packages/filterpy/discrete_bayes/discrete_bayes.py:23: DeprecationWarning: Please import `shift` from the `scipy.ndimage` namespace; the `scipy.ndimage.interpolation` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.ndimage.interpolation import shift

frigate/test/test_camera_pw.py:12
  /build/frigate-0.17.2-source/frigate/test/test_camera_pw.py:12: SyntaxWarning: invalid escape sequence '\{'
    "rtsp://user:password`~!@#$%^&*()-_;',.<>:\"\{\}\[\]@@192.168.0.2:554/live"

frigate/test/http_api/test_http_app.py: 2 warnings
frigate/test/http_api/test_http_camera_access.py: 12 warnings
frigate/test/http_api/test_http_event.py: 23 warnings
frigate/test/http_api/test_http_media.py: 7 warnings
frigate/test/http_api/test_http_review.py: 33 warnings
  /build/frigate-0.17.2-source/frigate/api/fastapi_app.py:105: DeprecationWarning:
          on_event is deprecated, use lifespan event handlers instead.

          Read more about it in the
          [FastAPI docs for Lifespan Events](https://fastapi.tiangolo.com/advanced/events/).

    @app.on_event("startup")

frigate/test/http_api/test_http_app.py: 2 warnings
frigate/test/http_api/test_http_camera_access.py: 12 warnings
frigate/test/http_api/test_http_event.py: 23 warnings
frigate/test/http_api/test_http_media.py: 7 warnings
frigate/test/http_api/test_http_review.py: 33 warnings
  /nix/store/kdmih4vjbhhavr0lg8068wxfsh4ighx1-python3.13-fastapi-0.136.3/lib/python3.13/site-packages/fastapi/applications.py:4598: DeprecationWarning:
          on_event is deprecated, use lifespan event handlers instead.

          Read more about it in the
          [FastAPI docs for Lifespan Events](https://fastapi.tiangolo.com/advanced/events/).

    return self.router.on_event(event_type)  # ty: ignore[deprecated]

frigate/test/http_api/test_http_camera_access.py: 4 warnings
frigate/test/http_api/test_http_event.py: 21 warnings
  /build/frigate-0.17.2-source/frigate/api/event.py:139: DeprecationWarning: deprecated
    include_thumbnails = params.include_thumbnails

frigate/test/http_api/test_http_camera_access.py: 2 warnings
frigate/test/http_api/test_http_media.py: 6 warnings
frigate/test/http_api/test_http_review.py: 5 warnings
  /build/frigate-0.17.2-source/frigate/util/time.py:78: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    dt = datetime.datetime.utcfromtimestamp(current).replace(tzinfo=pytz.UTC)

frigate/test/http_api/test_http_camera_access.py: 2 warnings
frigate/test/http_api/test_http_media.py: 11 warnings
frigate/test/http_api/test_http_review.py: 13 warnings
  /build/frigate-0.17.2-source/frigate/util/time.py:85: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    dt = datetime.datetime.utcfromtimestamp(current).replace(tzinfo=pytz.UTC)

frigate/test/http_api/test_http_event.py::TestHttpApp::test_events_search_match_multilingual_attribute
frigate/test/http_api/test_http_event.py::TestHttpApp::test_events_search_match_multilingual_attribute
  /build/frigate-0.17.2-source/frigate/api/event.py:517: DeprecationWarning: deprecated
    include_thumbnails = params.include_thumbnails

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_given_tensor_input_should_return_lfiltered_detections
  /build/frigate-0.17.2-source/frigate/test/test_object_detector.py:119: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    test_cfg = parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_call_api_detect_raw_with_transposed_tensor
  /build/frigate-0.17.2-source/frigate/test/test_object_detector.py:70: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    test_cfg = parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py::TestLocalObjectDetector::test_detect_raw_given_tensor_input_should_return_api_detect_raw_result
  /build/frigate-0.17.2-source/frigate/test/test_object_detector.py:47: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    detector_config=parse_obj_as(DetectorConfig, {"type": "cpu", "model": {}})

frigate/test/test_object_detector.py: 13 warnings
  /build/frigate-0.17.2-source/frigate/test/test_object_detector.py:22: PydanticDeprecatedSince20: `parse_obj_as` is deprecated. Use `pydantic.TypeAdapter.validate_python` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.13/migration/
    test_cfg = parse_obj_as(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frigate/test/http_api/test_http_review.py::TestHttpReview::test_review_activity_motion - AssertionError: {'motion': 50.5, 'camera': 'front_door', 'start_time': 1783...
==== 1 failed, 242 passed, 5 deselected, 239 warnings in 104.18s (0:01:44) =====
```
### Additional context

For some reason Frigate is returning response with `{"start_time": 1}` instead of current timestamp number. Last change related to tests in the codebase was a month ago but I can't see anything related to `test_review_activity_motion` test. I've disabled it on my host by overriding `frigate` and now it's building fine, but it might not be a proper solution.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540663
