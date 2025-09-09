From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frigate: provide ssdlite_mobilenet_v2 for openvino
Date: Tue, 09 Sep 2025 12:52:48 +0000
Message-ID: <441450.c3270608896@nixpkgs.nixlore.dev>
In-Reply-To: <441450@nixpkgs.nixlore.dev>
References: <441450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441450#issuecomment-3270608896
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt How about testing your stuff first before closing my PR?

While you are right that the code was mostly AI generated, you are missing that the model conversion requires the handling of the legacy `transformations_config` and `tensorflow_object_detection_api_pipeline_config` parameters from https://github.com/blakeblackshear/frigate/blob/fd6e7afea9e07899f7a71970aa838f78dfed4027/docker/main/build_ov_model.py

Frigate is failing to use your model because it has too many outputs, see https://github.com/blakeblackshear/frigate/blob/fd6e7afea9e07899f7a71970aa838f78dfed4027/frigate/detectors/plugins/openvino.py#L71

Combining these 4 outputs into a single output as expected by Frigate as being done in my PR seems like the right approach, but unfortunately the resulting model contains some kind of error of which I don't know how to fix it.
