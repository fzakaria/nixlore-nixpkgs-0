From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 06:07:13 +0000
Message-ID: <522111.c4495052066@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4495052066
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok can we try this patch? Looks like this is an issue with implicit copy of a std::unique_ptr on libc++ on apple sdk 26. I'll send an email to the CASA team (as I can't open an issue or send in PRs upstream 😢 )
```patch
--- a/msvis/MSVis/statistics/Vi2DataProvider.h
+++ b/msvis/MSVis/statistics/Vi2DataProvider.h
@@ -121,7 +121,7 @@ public:
 	}

 	Vi2DataProvider(Vi2DataProvider&& other)
-		: vi2(other.vi2)
+		: vi2(std::move(other.vi2))
 		, mergedColumns(other.mergedColumns)
 		, datasetIndex(other.datasetIndex)
 		, datasetChunkOrigin(other.datasetChunkOrigin)
@@ -130,14 +130,13 @@ public:
 		, component(other.component)
 		, use_data_weights(other.use_data_weights)
 		, omit_flagged_data(other.omit_flagged_data)
-		, data_iterator(other.data_iterator)
-		, weights_iterator(other.weights_iterator)
-		, mask_iterator(other.mask_iterator) {
-		other.vi2 = nullptr;
+		, data_iterator(std::move(other.data_iterator))
+		, weights_iterator(std::move(other.weights_iterator))
+		, mask_iterator(std::move(other.mask_iterator)) {
 	}

 	Vi2DataProvider& operator=(Vi2DataProvider&& other) {
-		vi2 = other.vi2;
+		vi2 = std::move(other.vi2);
 		mergedColumns = other.mergedColumns;
 		datasetIndex = other.datasetIndex;
 		datasetChunkOrigin = other.datasetChunkOrigin;
@@ -146,10 +145,9 @@ public:
 		component = other.component;
 		const_cast<casacore::Bool&> (use_data_weights) = other.use_data_weights;
 		const_cast<casacore::Bool&> (omit_flagged_data) = other.omit_flagged_data;
-		data_iterator = other.data_iterator;
-		weights_iterator = other.weights_iterator;
-		mask_iterator = other.mask_iterator;
-		other.vi2 = nullptr;
+		data_iterator = std::move(other.data_iterator);
+		weights_iterator = std::move(other.weights_iterator);
+		mask_iterator = std::move(other.mask_iterator);
 		return *this;
 	}
```
